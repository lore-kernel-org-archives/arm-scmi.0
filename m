Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796379222;
	b=OKBDuCAwHeD73fxnupMR+uKPXsuYTrl/W/wH11T/TB/6KIn651VA71mEFeI5fhoaO1wm
	 13P0q4KKDt+oebuROUqlUG1+9LO3PasW8qlE2uhmS9MDOZjQvJepjatoCig+JeijF+gz0
	 Ev81Pby45jekeDEqYcKtZ3SJ/m8JZZTzCEb+xIOdLzN1MRa39VVttOYdtX1BBeIt0RzIX
	 BvZqrKmRoV1KTQZNmmJmpt5lJo3FiJaNFWzZQKwiG0VKLqAQhLbiqUZduX6s7RLo+09a7
	 HaoTSUkjYYueirlcCu50u0umGYplahNQzpQfuOrpbcNUwaJ8uZ9AVDg0RKgmE96HMmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379222;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=di3rYNewruly+hE/rvlT9tUgb8P7b9RwZBhf6O1eHKw=;
	b=SCwX7p+dGc7V0cGJCP/OJvriegYwMrgwPQeZLZAuYKjyT+pc74/otizZxojDvDqtESkv
	 +Bha4NFyVXkxS5chBqTtEbNzB9XGi5GUQ1jh1TWn7PIVdfsLyFHK3hM9UrQJBmGv0D0TK
	 CwhJ6FBMR9sejh/X3h/TBMbSB2bg9P90hJYnAXV1Yjar2yU8ljBFc66f+zr2IueaFDq5a
	 nfjWkXIEq3XmgGkpnHT019uoSC2E5mBEcbyK+xylbq7U70dLXXWjgV/5xc+nywPqVybFh
	 vKyrcMoxjL9KSebB4fmbfASgP0O8cbDVVP9yxxJp1fYg3Y4XrhLny7LFxAbEOAR+HWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=cqJ5toDY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.11
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013011.outbound.protection.outlook.com [40.107.162.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA558606A322
	for <arm-scmi@vger.kernel.org>; Fri,  4 Dec 2026 10:13:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA558606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=cqJ5toDY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zShEneRR0BJanL5pfpn092/UY6OcwTwWNpSEGO63JlyVmBTcpSBT4ILm1RF5F203yiNgrv/uL97fwWYxCFY2CqQS5Nsw1uaGRjFepoAROYCox3gPIcgM2qxsLE6vk1w2qn24jIvFaJ9WxMVcpVgx1xtqrqtavQSAgH93yaA5tSfWoiXwOiUeQvnmSurg33h99WpysphNjDlrSvSPdQWsYqsDJPR+DRfHjf24XWdHaCnTjmH8s1PfkuOLnqGbwhfs+jdmvokD9ngOCp52nnZM1IVrn61GeRCH8pInmKxY5V0JfgifIiRJQNM+TD7Ioi1of+tDLSqZ+aLU1ho5xUzm/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=di3rYNewruly+hE/rvlT9tUgb8P7b9RwZBhf6O1eHKw=;
 b=nLdj3UEwCt6ZSUdjcK1JowRHzrGWsnti3uc7hXzExbVWshSzybtyYV3+w0rz37LpGwMBRvDhHgMjQ9v0hvSSuI9T49Zhoo9ib51prRozkoMLCZmeC6cnoxx1zp2KFL20LYxeJFQfkTtACIR8lQ8q1Zg+4zfTB/w0enMW60xPNj4P7ICMrtiFeYDZVzlKZ8KTXWaGjt6VTCONy4Q7kIYGKgkrK9IqPC2I0iMDuGfbvBTY9OTr5F8QFZ63DGgoV5GDXfaR3ImaUiz2g96L48KkZ36HningEmV3MyHomJ/ADchW1ebIDt6TUiMSyyHyECKoQjIlP8MfBAOwxnemI9B7CQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=di3rYNewruly+hE/rvlT9tUgb8P7b9RwZBhf6O1eHKw=;
 b=cqJ5toDYcTMvMbNMNPFhaY9rS7M0nQozc4vPGXQaAn7sVOBsbw6aUwojy2iyvgwtuhYUW4rJUhMUI2Mzy1FB6elYBOBnXqHOqkBI/ezcZ4ms5j4lOh/MHd6cV+/LjBqYAvU4aB0LdWyU1hzqFFYo1kanvEJKYJGG+/5D3+61/nMFjvY8Io7wIvkhGlAVJCCaDcfYba5m97dZ60LkwYBi9OecFGc7xtc0gu7YQACyJFHf5V1SwqXTRc67/tkp96tz8TZowrm/WETBl02IBm4yvoJucX+ldinlZI3s++Pt0+G9sVdKIxlhBclqHsb9/eOLkHbotc7I1sD+YvjYgs6JlA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by GVXPR04MB11692.eurprd04.prod.outlook.com (2603:10a6:150:2e5::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 10:13:37 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 10:13:37 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
To: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Cc: Peng Fan <peng.fan@oss.nxp.com>,
	Peng Fan <peng.fan@nxp.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Shawn Guo <shawnguo@kernel.org>,
	arm-scmi@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Zijie Zhao <zzjas98@gmail.com>
Subject: Re: [PATCH] firmware: arm_scmi: imx: Check syslog reply length against word count
Date: Fri,  4 Dec 2026 18:10:15 +0800
Message-ID: <20261204101017.481016-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261203-kbug-l1808-v1-1-bc6587da52ca@gmail.com>
References:
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR02CA0131.apcprd02.prod.outlook.com
 (2603:1096:4:188::6) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Mailing-List: arm-scmi@vger.kernel.org
List-Id: <arm-scmi.vger.kernel.org>
List-Post: <mailto:arm-scmi@vger.kernel.org>
List-Help: <mailto:arm-scmi+help@vger.kernel.org>
List-Subscribe: <mailto:arm-scmi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:arm-scmi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:arm-scmi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|GVXPR04MB11692:EE_
X-MS-Office365-Filtering-Correlation-Id: 2bb96e75-9783-41f8-d179-08df51ef430b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|1800799024|7416014|376014|11063799006|6133799003|22082099003|261009223027099003|18002099003|3023799007|56012099006|10067099003|261022105027099003|261102123227099003|261026121527099003|261022075727099003|261028144727099003|261026140227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	hgwf8Q3V66WLNNzYsZcNAQ5q+vkdXcIL243JG3LMjl+Nh7tCdYyaozWmFF9Fn1x+tkBcqdkfnMpfsTQNBzG0mvF32GzL3G+OvrwYkGzdPQ2kLgsRL+YlUPbIrwezPUtT6ftWNkuLfAS35qYy/sn0rlFVF3T89c9Quo+7kgU8LNUUht7T7mdzk5BEvZV/9XIRZmQvuWmxhhJcapIUhGlVynLJgJ7VOuS4j/w1KN5GW8gRxtdFfOw8nhGNXBTPBtKjKjl98z3GWfw3YAlnZ5B7VeZnERgcMukbfBobUYW0dHwWAF+qhk5owXTlMTGBv1L7t4rLBpeFDQKv7PRDVcUkSHOwmfuR5gYuFNaRp3I8jv89gekchoCVbRh6i7TrL02x8v9ByH2SNNTxna6FUn7VTXa+EdHMMbeP6rxPHht6vj5HA45heKJSetzyy/VzdXNSsUBndTdjpLMfJKL+IT35PbeM9jaXDuh98c2k3RGSMFFG4+XnIVFJ1kTdQViobIQNlLCsfpYH/0YI9k/jUqUweyyaU2kfqOplKksA0DESymW2y8jVJhC+SME4LKuR4kgCvKqwswKQNvVEFJ3PsWLEP5bBhqUzE/laa35kI76K1A6xlCejT0WxWx7wXnUaIhdeDtjcChJ1/Gh+NwDqIBPG/iBHVhJlw/eMR4fqG4/nLpA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM8PR04MB7874.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(1800799024)(7416014)(376014)(11063799006)(6133799003)(22082099003)(261009223027099003)(18002099003)(3023799007)(56012099006)(10067099003)(261022105027099003)(261102123227099003)(261026121527099003)(261022075727099003)(261028144727099003)(261026140227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?+YNFKMVEL6K716dJQPW23YWz7wrIPEqfD+fOkHFW2JHg3AUqncJbPNYXPzsx?=
 =?us-ascii?Q?TDDF78We6tIyU69tqMow4e8HItllD7XDRD+vzbJXMzEBYYvzaz5pkMq65/FR?=
 =?us-ascii?Q?DNSoqzMIqltd2cQYHQov+kvDBJNeILthn5qehzPpP1zY26XGecacL7YwltTU?=
 =?us-ascii?Q?iTmDx+OtnT5grgmYxNhOWCEMdl+4txXYyFEse7FjepFbYEmietZIXHN1pTCt?=
 =?us-ascii?Q?FHInAa127qpm+oYKwdM7UTP9uH4UrY9WaZO5qmDlLQVtP8HvKOHokEKc7Lh5?=
 =?us-ascii?Q?aAo2FV9lFXkPN2ZsaEU2ZY7HrJ7SeWvZkRlTJBuquReCOntfDmtGXMdaknNe?=
 =?us-ascii?Q?EOhdm6z+QG6SencKRo6Yizo2lyvmZeqxHD840tjHYRZAySj5dKBm600o9OHQ?=
 =?us-ascii?Q?mel4ekB34M+ZHZMJcrT6w0zejc/FIwpR5xgLGwY+rXHpl+mbDa50rktSsgCI?=
 =?us-ascii?Q?9FiMZoYt/YzbBvc98rEqrEir/1+2SxVi2Ud97Aj0IR4DqiyNo/DneEwNvMkp?=
 =?us-ascii?Q?MbDbt8mwjKwxJFosY/uMe0T+nVUBFbKbCHYnFyHsPJeF0AR/DCsvJG6CGbzA?=
 =?us-ascii?Q?SicRv/a6m8AFDNu3Re5Gqgmxh1raeStDaQV+w9e5q0nzd7X7xwMME05iY73G?=
 =?us-ascii?Q?sCDE8zC1Y9iGOMfPP5Uchv1U6xum8t8yWL5e/1D4iCIqq9o0kLDTvMj68H/D?=
 =?us-ascii?Q?sEIhZQcM8O9ReDCB+fh4oSlDu4TAAYPQBBKKfSSxA/tItw3Op4sy3utzBEPP?=
 =?us-ascii?Q?WeQBXWdW3+xFRsnFwrIeopJcB/WJWkVfffSSR/gPSKyz43Sx6tIdcTcaLvk/?=
 =?us-ascii?Q?f+raZlw4civElQHIGVMDgj7Xwkhfo17VMhkHReY9SOn6RD/rrk27rGroWszd?=
 =?us-ascii?Q?60XlratmJaxWu3iE/SFl2iiBIyWGqKFlIeGFo2eMaUDpT6rpZ1OSmwuqT89p?=
 =?us-ascii?Q?PY6mY/wQ2BvhUCgcdL3eeIfMcBEsOt7Xwgt2TvPts3EsD0IufRSuvr8bON5x?=
 =?us-ascii?Q?0wjscXzFPMIplLAGYnmaMPPefJGjMRIXZ38h+1X4X6xEfzrBFhZnMmt1IhTB?=
 =?us-ascii?Q?yd0ULaIk1Yl7ZTWy5MpwbfqafBFTeagYVE5f8yUz05UWhnraoazk5L1YpJbv?=
 =?us-ascii?Q?bc/RmN/3/XFxnDZge+52aNpWs9M092vIwLw8/b2IuQYCxuJoCZbdecxd1fjx?=
 =?us-ascii?Q?IoG8DkxQa2/SCCoFafUk0upMsuThGP/fi23XLX0iTN+1gs97VNYCM4cym8xK?=
 =?us-ascii?Q?8L5X14LVGHQezp7uG982wNjLx16SqDorIccnWbgILSDFSNxXKq/yWySKoMcr?=
 =?us-ascii?Q?i0bYSiIikiVnSdd61gF3UZ7Ant49V8PTQAehq5EBrJQRkfL49S+5GPgMzlRa?=
 =?us-ascii?Q?FFqZuSfiEdtrju4jij6U8Qc2nwTLhW9PXo2HsfJucv8sspPYU7ume6qvolhw?=
 =?us-ascii?Q?Z6aVpQcQxPid7ltrFc5RBDQfhH48qBJtdXO5R33IpFpfYVRXTjwNPZ28nDeO?=
 =?us-ascii?Q?X0/6k7tRWORL271g1EyZEF01mh29JDfUDkVE73BWPQJLWDsYgpltYXERnbYi?=
 =?us-ascii?Q?BJo5ORFgRNV5TR/YaZPvWjg1dcbpSeMDAPzxJDwCH1n/+Xe4m83QzM7le9Dc?=
 =?us-ascii?Q?9Y7lgn0RX9nUcdA/oweAQJud1FGIz0fux5Tevy6ciAwS+EUvbasG2ZYzbVxS?=
 =?us-ascii?Q?lE/dMU52ZNfoCjKHj5n7a+T6Xzys67Ar3lVx/+az3LBwQvFLWrFJcLfr+Zl9?=
 =?us-ascii?Q?SUvO3FBYcUNwxFU8qDiH8Z23SbavjQ+F2gAHR1G6o0JxfH0gt80P?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2bb96e75-9783-41f8-d179-08df51ef430b
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:13:37.6596
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fdtNjzME/lyZ79QrlsoU45h9HSXp+80mt3VjBn7jxijIlHdGNHNt4IPSE1ceE5XfgeoOQ/ujwWu16xl+8GFULFJr+3za3MetWj5nQ5dyVqba7CQFxtzdIEU32/x8WxWp
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB11692

On Thu, 03 Dec 2026 17:29:25 -0600 Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org> wrote:

> From: Zijie Zhao <zzjas98@gmail.com>
> 
> iter_misc_syslog_update_state() takes the number of returned words from
> the SYSLOG_GET reply and the iterator then copies that many words from
> the RX buffer without checking the reply length. A reply announcing more
> words than it carries copies stale data, or memory past the RX buffer,
> into the syslog dumped to debugfs. Reject such replies.
> 
> Found by a static analysis tool.
> 
> Fixes: 4fa62e80c7db ("firmware: arm_scmi: imx: Support getting syslog of MISC protocol")
> Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
> ---
> The patch is against mainline. In linux-next the file has moved to
> drivers/firmware/arm/scmi/vendors/imx/ by 49c49ca0c4d0 ("firmware: arm:
> Group interface drivers under arm/"); the changed function is identical there.
> 
> The fix and the changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
> 
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=1):
>   drivers/firmware/arm_scmi/vendors/imx/imx-sm-misc.o; no new warnings.
> - checkpatch.pl --strict: no errors or warnings.
> ---
>  drivers/firmware/arm_scmi/vendors/imx/imx-sm-misc.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/firmware/arm_scmi/vendors/imx/imx-sm-misc.c b/drivers/firmware/arm_scmi/vendors/imx/imx-sm-misc.c
> index ed7499d72f19..ad338fc23f72 100644
> --- a/drivers/firmware/arm_scmi/vendors/imx/imx-sm-misc.c
> +++ b/drivers/firmware/arm_scmi/vendors/imx/imx-sm-misc.c
> @@ -446,6 +446,10 @@ static int iter_misc_syslog_update_state(struct scmi_iterator_state *st,
>  
>  	st->num_returned = RETURNED(r->numlogflags);
>  	st->num_remaining = REMAINING(r->numlogflags);
> +
> +	if (st->rx_len < sizeof(*r) + sizeof(r->syslog[0]) * st->num_returned)
> +		return -EINVAL;
> +
>  	*p->size = st->desc_index + st->num_returned;

Fine as defensive programming logic.

Reviewed-by: Peng Fan <peng.fan@nxp.com>
