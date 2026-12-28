using System;

namespace PayrollWebApp
{
    public class PayrollResult
    {
        public decimal StandardSalary { get; set; }
        public decimal Lop { get; set; }
        public decimal Gross { get; set; }
        public decimal Basic { get; set; }
        public decimal Da { get; set; }
        public decimal Pf { get; set; }
        public decimal Esi { get; set; }
        public decimal Pt { get; set; }
        public decimal TotalDeductions { get; set; }
        public decimal NetPay { get; set; }

        /// <summary>
        /// V14.8.1: employer PF on the same wage base as the employee share (12% of the capped wage).
        /// The EPS / EPF split, EDLI and admin charges needed for the ECR file are NOT calculated here.
        /// </summary>
        public decimal EmployerPf { get; set; }

        /// <summary>V14.8.1: non-null when an input was adjusted or the result needs attention (e.g. negative net pay).</summary>
        public string Warning { get; set; }
    }

    public static class PayrollCalculator
    {
        [Obsolete("This overload picks statutory rules using today's date, which is wrong when a past or future month is processed. Use the overload that takes StatutoryRules.Resolver(payrollMonth).")]
        public static PayrollResult Calculate(decimal previousSalary, decimal increment, decimal adjustment,
            int monthDays, decimal leaves, bool pfMember, bool esiMember,
            decimal salaryAdvance, decimal otherDeductions)
        {
            return Calculate(previousSalary, increment, adjustment, monthDays, leaves, pfMember, esiMember,
                salaryAdvance, otherDeductions, StatutoryRules.Resolver(DateTime.Today));
        }

        // Pass StatutoryRules.Resolver(new DateTime(year, month, 1)) so the rules in force for the payroll month apply.
        public static PayrollResult Calculate(decimal previousSalary, decimal increment, decimal adjustment,
            int monthDays, decimal leaves, bool pfMember, bool esiMember,
            decimal salaryAdvance, decimal otherDeductions, StatutoryRules rules)
        {
            if (rules == null) rules = StatutoryRules.CreateDefault();
            string warning = null;

            var standard = previousSalary + increment + adjustment;
            if (standard < 0m)
            {
                standard = 0m;
                warning = Add(warning, "Standard salary was negative and was treated as zero.");
            }

            if (leaves < 0m)
            {
                leaves = 0m;
                warning = Add(warning, "Negative leaves were treated as zero.");
            }
            if (monthDays > 0 && leaves > monthDays)
            {
                leaves = monthDays;
                warning = Add(warning, "Leaves exceeded the days in the month and were limited to the month length.");
            }

            var lop = monthDays <= 0 ? 0m : standard / monthDays * leaves;
            var gross = standard - lop;
            var basic = gross * rules.BasicPct;
            var da = gross * (1m - rules.BasicPct);

            // Round the wage bases to paise first so decimal division noise (e.g. ...0001) can never
            // push a contribution over a rupee boundary.
            var pfBasic = Math.Round(basic, 2, MidpointRounding.AwayFromZero);
            var esiWages = Math.Round(gross, 2, MidpointRounding.AwayFromZero);

            // PF: 12% of Basic, flat capped amount once Basic exceeds the cap. Half-rupees round up
            // (Math.Round's default is banker's rounding, which rounds 12.5 down to 12).
            var pf = pfMember
                ? Math.Round(pfBasic > rules.PfCapBasic ? rules.PfCapAmount : pfBasic * rules.PfPct, 0, MidpointRounding.AwayFromZero)
                : 0m;

            // ESI: eligibility is decided on the full monthly gross wage (the statutory ceiling is on gross
            // wages, not on Basic). The contribution is on the wages actually earned this month (after LOP)
            // and is rounded UP to the next rupee, as ESIC requires.
            var esi = (esiMember && standard <= rules.EsiMaxBasic)
                ? Math.Ceiling(esiWages * rules.EsiPct)
                : 0m;

            var pt = gross <= rules.Pt1Upto ? rules.Pt1Amt : gross <= rules.Pt2Upto ? rules.Pt2Amt : rules.Pt3Amt;
            var total = pf + esi + pt + salaryAdvance + otherDeductions;
            var net = Math.Round(gross - total, 0, MidpointRounding.AwayFromZero);

            if (net < 0m)
                warning = Add(warning, "Total deductions exceed gross pay, so net pay is negative. Check advances and other deductions.");

            return new PayrollResult
            {
                StandardSalary = standard,
                Lop = lop,
                Gross = gross,
                Basic = basic,
                Da = da,
                Pf = pf,
                Esi = esi,
                Pt = pt,
                TotalDeductions = total,
                NetPay = net,
                EmployerPf = pf,
                Warning = warning
            };
        }

        private static string Add(string existing, string message)
        {
            return String.IsNullOrEmpty(existing) ? message : existing + " " + message;
        }
    }
}
