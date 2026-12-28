// Standalone console test runner (no test framework needed).
// Build from a Developer Command Prompt in this folder:
//   csc /out:CalculatorTests.exe ..\App_Code\StatutoryRules.cs ..\App_Code\PayrollCalculator.cs CalculatorTests.cs
// Then run CalculatorTests.exe  (exit code 0 = all passed).
//
// V14.8.1: expectations below were computed by hand from the statutory rules, NOT by running the
// calculator, so they can catch calculator mistakes. (The old regression grid compared the calculator
// with a copy of its own previous formulas, which also locked in the old ESI and rounding errors.)
//
// Default rules used: Basic 80% of gross; PF 12% of Basic, flat 1,800 once Basic exceeds 15,000;
// ESI 0.75% on gross wages, only if full monthly gross <= 21,000, rounded UP to the next rupee;
// PT 0 up to 15,000, 150 up to 20,000, 200 above.
using System;
using PayrollWebApp;

public static class CalculatorTests
{
    static int _fail, _pass;

    static void Check(string name, decimal expected, decimal actual)
    {
        if (expected == actual) { _pass++; return; }
        _fail++;
        Console.WriteLine("FAIL " + name + ": expected " + expected + " but got " + actual);
    }

    static void CheckTrue(string name, bool condition)
    {
        if (condition) { _pass++; return; }
        _fail++;
        Console.WriteLine("FAIL " + name);
    }

    static PayrollResult Run(decimal prev, int days, decimal leaves, bool pf, bool esi, decimal adv, decimal oth)
    {
        return PayrollCalculator.Calculate(prev, 0m, 0m, days, leaves, pf, esi, adv, oth, StatutoryRules.CreateDefault());
    }

    static void Case(string name, decimal prev, int days, decimal leaves, bool pf, bool esi,
        decimal adv, decimal oth, decimal pfX, decimal esiX, decimal ptX, decimal totalX, decimal netX)
    {
        PayrollResult r = Run(prev, days, leaves, pf, esi, adv, oth);
        Check(name + " PF", pfX, r.Pf);
        Check(name + " ESI", esiX, r.Esi);
        Check(name + " PT", ptX, r.Pt);
        Check(name + " Total", totalX, r.TotalDeductions);
        Check(name + " Net", netX, r.NetPay);
    }

    public static int Main()
    {
        //   name                       salary  days leaves  pf    esi   adv   oth     PF     ESI    PT   total     net
        Case("A 30000",                 30000m, 30, 0m,   true,  true,  0m,    0m,   1800m,    0m, 200m, 2000m, 28000m);
        Case("B 20000 PT slab2",        20000m, 30, 0m,   true,  true,  0m,    0m,   1800m,  150m, 150m, 2100m, 17900m);
        Case("C 15000 PT zero",         15000m, 30, 0m,   true,  true,  0m,    0m,   1440m,  113m,   0m, 1553m, 13447m); // ESI 112.5 -> 113
        Case("D ESI ceiling 21000",     21000m, 30, 0m,   true,  true,  0m,    0m,   1800m,  158m, 200m, 2158m, 18842m); // ESI 157.5 -> 158
        Case("D2 just above ceiling",   21001m, 30, 0m,   true,  true,  0m,    0m,   1800m,    0m, 200m, 2000m, 19001m);
        Case("E 40000",                 40000m, 30, 0m,   true,  true,  0m,    0m,   1800m,    0m, 200m, 2000m, 38000m);
        Case("F LOP 3 days",            30000m, 30, 3m,   true,  true,  0m,    0m,   1800m,    0m, 200m, 2000m, 25000m);
        Case("G zero month days",       30000m,  0, 5m,   true,  true,  0m,    0m,   1800m,    0m, 200m, 2000m, 28000m);
        Case("H advance+other",         30000m, 30, 0m,   true,  true,  1000m, 500m, 1800m,    0m, 200m, 3500m, 26500m);
        Case("I not PF/ESI member",     30000m, 30, 0m,   false, false, 0m,    0m,      0m,    0m, 200m,  200m, 29800m);
        Case("J just over 15000",       15001m, 30, 0m,   true,  true,  0m,    0m,   1440m,  113m, 150m, 1703m, 13298m);
        Case("K just over 20000",       20001m, 30, 0m,   true,  true,  0m,    0m,   1800m,  151m, 200m, 2151m, 17850m);
        // ESI eligibility uses the full monthly gross (20,000 <= 21,000) but the contribution uses earned wages (18,000).
        Case("L LOP keeps ESI eligible",20000m, 30, 3m,   true,  true,  0m,    0m,   1728m,  135m, 150m, 2013m, 15987m);

        // Leaves above the month length are limited, never produce negative gross.
        PayrollResult n = Run(30000m, 30, 40m, true, true, 0m, 0m);
        Check("N gross", 0m, n.Gross);
        Check("N net", 0m, n.NetPay);
        CheckTrue("N warning", n.Warning != null);

        // Deductions above gross pay are flagged.
        PayrollResult o = Run(10000m, 30, 0m, true, true, 0m, 12000m);
        Check("O PF", 960m, o.Pf);
        Check("O ESI", 75m, o.Esi);
        Check("O Net", -3035m, o.NetPay);
        CheckTrue("O warning", o.Warning != null);

        // A normal case has no warning, and employer PF mirrors the employee wage base.
        PayrollResult a = Run(30000m, 30, 0m, true, true, 0m, 0m);
        CheckTrue("A no warning", a.Warning == null);
        Check("A employer PF", 1800m, a.EmployerPf);

        // Half-rupee PF rounds UP (banker's rounding would give 12). Basic 100% and PF 12.5% => 12.5 -> 13.
        StatutoryRules half = StatutoryRules.CreateDefault();
        half.Apply(StatutoryRules.BasicPercent, 1m);
        half.Apply(StatutoryRules.PfRate, 0.125m);
        PayrollResult h = PayrollCalculator.Calculate(100m, 0m, 0m, 30, 0m, true, true, 0m, 0m, half);
        Check("half PF rounds up", 13m, h.Pf);
        Check("half ESI rounds up", 1m, h.Esi);   // 0.75 -> 1
        Check("half Net", 86m, h.NetPay);

        // Custom rules: ESI ceiling raised to 25,000 -> a 24,000 salary now pays ESI (0.75% of 24,000 = 180).
        StatutoryRules custom = StatutoryRules.CreateDefault();
        custom.Apply(StatutoryRules.EsiCeiling, 25000m);
        PayrollResult c = PayrollCalculator.Calculate(24000m, 0m, 0m, 30, 0m, true, true, 0m, 0m, custom);
        Check("custom ESI", 180m, c.Esi);
        Check("custom Net", 21820m, c.NetPay);   // 24000 - (1800 + 180 + 200)

        // Null rules fall back to defaults.
        Check("null rules", 28000m, PayrollCalculator.Calculate(30000m, 0m, 0m, 30, 0m, true, true, 0m, 0m, null).NetPay);

        // Invariants over a wide grid (no oracle: these must hold for every input).
        int grid = 0;
        decimal[] salaries = { 0m, 9999m, 12000m, 15000m, 15000.5m, 17500m, 20000m, 20000.5m, 21000m, 21001m, 26250m, 31250m, 45000m, 120000m };
        decimal[] leaves = { 0m, 0.5m, 1m, 2.5m, 4m, 31m };
        int[] days = { 0, 28, 30, 31 };
        foreach (decimal s in salaries)
            foreach (decimal l in leaves)
                foreach (int d in days)
                    foreach (bool pf in new[] { true, false })
                        foreach (bool esi in new[] { true, false })
                        {
                            PayrollResult r = PayrollCalculator.Calculate(s, 500m, -200m, d, l, pf, esi, 100m, 50m, StatutoryRules.CreateDefault());
                            string id = "grid s=" + s + " l=" + l + " d=" + d + " pf=" + pf + " esi=" + esi;
                            CheckTrue(id + " gross<=standard", r.Gross <= r.StandardSalary);
                            CheckTrue(id + " gross>=0", r.Gross >= 0m);
                            CheckTrue(id + " PF<=1800", r.Pf <= 1800m);
                            CheckTrue(id + " PF whole rupee", r.Pf == Math.Round(r.Pf, 0));
                            CheckTrue(id + " ESI whole rupee", r.Esi == Math.Round(r.Esi, 0));
                            CheckTrue(id + " no ESI above ceiling", r.StandardSalary <= 21000m || r.Esi == 0m);
                            CheckTrue(id + " non-members pay nothing", (pf || r.Pf == 0m) && (esi || r.Esi == 0m));
                            Check(id + " net", Math.Round(r.Gross - r.TotalDeductions, 0, MidpointRounding.AwayFromZero), r.NetPay);
                            grid++;
                        }

        // Rule validation.
        if (StatutoryRules.Validate(StatutoryRules.PfRate, 12m) == null) { _fail++; Console.WriteLine("FAIL validate: rate 12 should be rejected"); } else _pass++;
        if (StatutoryRules.Validate(StatutoryRules.PfRate, 0.12m) != null) { _fail++; Console.WriteLine("FAIL validate: 0.12 should pass"); } else _pass++;
        if (StatutoryRules.Validate("NOPE", 1m) == null) { _fail++; Console.WriteLine("FAIL validate: unknown key"); } else _pass++;

        Console.WriteLine("Passed checks: " + _pass + ", failed: " + _fail + " (invariant grid cases: " + grid + ")");
        return _fail == 0 ? 0 : 1;
    }
}
