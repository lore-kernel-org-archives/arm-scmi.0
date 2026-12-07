Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796607298;
	b=RzHGOB7wXXnLuDNABHgvNO/JtpJI20aI4llCOYTiZNX7nYz+FhYqlP66EA1CEaA9xhPA
	 0MWU8axAJ2MbuR9nWa4C4hi+W37DizR3Ngu89sX3JJxE5wdFoQul9vqVnrOt3IByhbhPm
	 rNnAzOvfG7n5q+tJqZKg/DYBEwjVS7XX/T/1VVPXsicPBvnGHqBP7SqlRGibqbqUzMdNh
	 KU8OyzYfdxUF/Ik7RVPKZ/MOqv2mCZWAkejWKpNkZDyzgqS38fBEcUM424ZQeQz8KWZUG
	 P7s4Dog021czxkDi6rChbwMx604Ty+ca081C09TZHEbAdctlssNs5uqWKTq5ZOLEQ3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796607298;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=fjTocvgcO6sipiRKjVT3cwx9zmCEdqVdupmogdw0CaU=;
	b=D2cwZmzOkm1dQnClUYZHdMRUbW70g1Ib8KQkQJkbsWWggu6GItydmFqEh8Sn8CFo4oUs
	 uActrNlaqbNyo8IWvxlQqwqEYxQFt4uYH3lwBwFqyTrVLti46YyWjGZYeldyBXdDNg+br
	 s+Y47kMVeUaLWpNeJMKXmL2mW1bwnCgJgegd0FRga/3mZlFdgqZnnfdhn2WCwzP44cAjE
	 7n8s5VMJEF+jWfIafA7YR0Bs/P+nTrsfmctTEcVsM4PgUXLgY4SC1fcQ3qO3iZVFs+29W
	 joUuDjGgX6KGkYhKa5vU5TtX60tNWlkMq0S3DfSPCIM4sG/6XfOrnEf2IiLpQiZjP6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=FAxyYI0F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.11
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013011.outbound.protection.outlook.com [40.107.159.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB4C606A33A;
	Mon,  7 Dec 2026 01:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BB4C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=FAxyYI0F
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rsebo0LMl8JXCEwTwrnrqhv1YUXE7Cz2zFAcELpNCrWuhPqz4Wr4GpGdwMxLAktKslkpRoxELD3SDRXXhtC14o6XaeSW8moc9cSsrmpEH7y0elhY4LXue5syamWiXY7UdcCOGrLCF0MT5pqjiU19iXvyZKoVoa35PmBcpaIdTe6d6G+evmQ1c879gvxid4enRTerggeCp5X7qcKvqeK6iBCQdERe147/We8YFY0gcCnyOds/BNrbfBq4kn008cZykUWmmMiVlEFasvhjdzWHyTq0JxOxbSNew4xvY15zMKj01U6ed32YYgqWNbTTMUrc3LekgSQblvKYhGFhBTkH6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fjTocvgcO6sipiRKjVT3cwx9zmCEdqVdupmogdw0CaU=;
 b=bCaRJ6VynGNsvRx/Q8Ftj2EiK14MIJ/MbGmmOPqbuGm6e4o08KuRC+cpznn7W/6uOja0vSzxjC8YZmD5lNATshXJkJCp6S6G/ZSQ4qMMs1zgFHTJ//evs7gJVDGZZPHN0PhtsyuzR1t/eExdJ1qvMq97JAPaS6u1YWWNWiUhlNfPjvT9qCpgXYmB6v1VwcuWiRrHAaJ95rbiCK0JJ9FHXqoDFh554nLLX6sX0QLhqnUNGVoHMQXCgMJ2HBZPHNFjI249kauBZRztawyR6GC/EvgVf6GczACk9fELJZ3VQjF3sXS5jRSKt3J7uVRxoSYMwN7NePwphL/tzfZZrX6BKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fjTocvgcO6sipiRKjVT3cwx9zmCEdqVdupmogdw0CaU=;
 b=FAxyYI0FX3cG+AnLsxrpOTyLFHjo2hR/UGcTtgSaCyE+onk2Yuxdv2kafSmJrdF1mMZv7KWBHayafb1tefaP8wIEfHq41ZxHbcVA7Us2EF75wczyBHT1kN+CUPDc48Br8BNHyjLkw3qfzJJvJ916OPAvfqHq9xXLjsGeV1Ft3hd2xxVxpZsoysVZxBYqvo1oyi+wHYXDT1ibVA1+wsRa1FP8kLLrMQyqhbrDVcyO4adasZW6q6SDFeC4v/7sDwMDYcOxZAdK6cjGdz8MLiNq6YaToZZ5pNGh33oqtadtH+7g1eotDi06jrMIqv40L+QmvzahYg47QGrIl27+2S6h8Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by AM8PR04MB7475.eurprd04.prod.outlook.com (2603:10a6:20b:1d4::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 01:34:55 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 01:34:55 +0000
Date: Mon, 7 Dec 2026 09:40:08 +0800
From: Peng Fan <peng.fan@oss.nxp.com>
To: Philip Radford <philip.radford@arm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org, sudeep.holla@arm.com,
	cristian.marussi@arm.com, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v1 1/1] powercap: arm_scmi: Keep protocol ops private to
 each zone
Message-ID: <axYOeL4eEHL5WdLf@shlinux89>
References: <20261202083635.619055-1-philip.radford@arm.com>
 <20261202083635.619055-2-philip.radford@arm.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202083635.619055-2-philip.radford@arm.com>
X-ClientProxiedBy: SI1PR02CA0033.apcprd02.prod.outlook.com
 (2603:1096:4:1f6::14) To AM8PR04MB7874.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|AM8PR04MB7475:EE_
X-MS-Office365-Filtering-Correlation-Id: 1f8ac17d-7628-4794-4521-08df54024c3f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|19092799006|23010399003|376014|1800799024|11063799006|4143699003|261009223027099003|3023799007|22082099003|18002099003|56012099006|261026140227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ZKS4QjIHpZQAaP4Ra596eGIfxAACl69b9T0UnmfxMELOQOTgyOQxuI74dLfCaBBBosFw/1O9g8+N1vaciXwwVtpPgjcGaNPqnc+mViYNSTzV3zCdOlAEHoQquofnkhJ3mw8DfOU7T1ocZl9FGuDlWdlTazzLlBAdXYo8OzA6gPzpbPbFmIurCQBZVezntiffRRJAUFK1VuhhOJHqhgOUIgr+e+YFOdmt47avs7Zig3J5FpVSKCxM067Ro6WlbiUzETlN+RIut2TT4j5R6L+s1KDc2X/OS24smvP/9R5bouOKPw8RuevbhqLxvcwB2ll9nlWMUE76gzK8sMcFW3U6iUQJTRf8hFJdjPH4xr9h3YHH6zfz4adQ0ZP/U1KEEWUEt3yQaLSKOPPdjFNpRd/tSk+tXwdea4A/1/taOb0GD0Yob+Ycc420sbs+zaQiYidOWuQ0O/3qlRooMpHvSM4dVY3VLft9Cu/DxP0ehDBgkRWX3b59WkP+WbWwNBo6YF0iuI/nQLVtwfYFw0rgsZjOLgJiMQNlqm4NIP8FfhZr8OdNS29o0K0na+v3zjF7LK4FDSQZmPb2T0PVev01+dsGLq/UAS6ZRI6eU09LxYM4cgA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM8PR04MB7874.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(19092799006)(23010399003)(376014)(1800799024)(11063799006)(4143699003)(261009223027099003)(3023799007)(22082099003)(18002099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?AHAftxP3+d/rAjBT6+5MfS5hLPq7AVXjg0H3nkqYkCsyOE0wOYIRB2wQhgP6?=
 =?us-ascii?Q?EhyuWIiHv1HEiCbt9Fx97ZMw5k8Tq+I+5+t5UwV+OWQXAaqCSQfIszOCGb0Q?=
 =?us-ascii?Q?PLU9mpG075WNYl9ku0h7g4dQrMQZimeghDtplRgGbCJziXMwGGuIeMSkmLwX?=
 =?us-ascii?Q?uGkFSHXyEJsfvEBP1NQ9D73eYqtdjQtezUCxoiblBTs+vsb6XSBi6pw+vYxQ?=
 =?us-ascii?Q?7BJXDUcrFP+aAGj8NukZX2a4ht0SwHQ9aaTBbp9XRhUBbczxOz8vJ8vbqrwd?=
 =?us-ascii?Q?rSmiYDmgYO5QbJZf1Uxq2e2XxkZ3dMoCdP37YN56uUydRCgyo/JYLfJnayi9?=
 =?us-ascii?Q?Vk/wnTkOWW+CcGpGf/gb5T/H/VADXkMyASWVDeU3OL0hnV69RlT8BOZF+mbS?=
 =?us-ascii?Q?K4ao1aM84S7Lmbcgg6/8OP4RmBnNXoKoBosg/OdKfSiz22sy1IQdxp/FydkF?=
 =?us-ascii?Q?hdRDp5jiFVPuwz/1Y5hxe9d5sbXoVk+omW1PkU7YJ+wt4woLBO6/XJgY4367?=
 =?us-ascii?Q?FWHO1j7RsLPIU61zudpJrmeZCre5vcBs+mcwW41QhyEPz4qe9ONFj8MaKWi7?=
 =?us-ascii?Q?8S/M2fyedzS5eTm9KS+BY7EK4bhLU1wZxF9oon1ed1J6oKGH9X14w/K3+PqH?=
 =?us-ascii?Q?JA8cFuD3R/WGcjcVegbeAhyCnEmUssj5O6Iiux56d3QCWxDeuv3SrvGulCOb?=
 =?us-ascii?Q?T+01imXQvHbwVVy3cxRudoGTuRbsPbNgQaivGX7aBXVe6vNlXjDOgB+G2uR6?=
 =?us-ascii?Q?LOb3D9aImGgebIFDUvhOLLcB8IyAFf+S3c7A53Uz3cL3DNNsUjwYRXHjIGS1?=
 =?us-ascii?Q?7Pd9zsvAbelmKHwiCqX6xpSJzjqJJK7mdE3mz0nzEWGgKfHZ3pc+bPfjYtNB?=
 =?us-ascii?Q?3aXrqNU3sC2cQnHaZOL3Kx/qWaGsgo+gpNT/SpG/DJg8NpLpa2Ar9rNom0Wq?=
 =?us-ascii?Q?54+gfl7eZaup5dNDcBAQlj8gJkyP9rMinuORfBnx0eNhjURh9h0/EDU0HktP?=
 =?us-ascii?Q?xVxia2v3YyuzfdjZo7/zeJnPiDf5F4zhYykUD6C+uov+u/Hjyu9xA30avDWT?=
 =?us-ascii?Q?Gae6YKzj31tyGskuenfwpTRnYHgQGd8Yc0ndU0z2JecpxR172DUro9x2Djly?=
 =?us-ascii?Q?KnmjstigZhJy7spcQVssit3ev4UBcY3NNlwbMM4HCB3LMMr66IoOYbg4QSYA?=
 =?us-ascii?Q?K+Y2avtcKAN+J9MmT9iwpWh3kqCJyCcG3d85uTHbWzdgqYwLtRaGy9YOsOpP?=
 =?us-ascii?Q?IHKo/7nM4mXkdOBlDrHcCtzulGElywU9eHvNI1GNsQroHQG83Djk2jSIFxPq?=
 =?us-ascii?Q?wmbcpdAR98qfVipsFNV6Fp+XLy2/CNTd3ITXRGeVRR/2wcPHe8PLWwy959lK?=
 =?us-ascii?Q?Mg58dvyyV4CJhQiatnMn8vp/yvw0eJ1SXf0KEH8N1/766C57wosqage7P/GS?=
 =?us-ascii?Q?8yT59p8iNuBMaFTfNnSR1l61OpNLRJPgq6uMDjiBIqqh7TLjfQP8uxtyTayv?=
 =?us-ascii?Q?1y9uCwli5LNEkIl/VaIl2qGH0wPqz9JTt376Gcj5RYD/zStwue+Ie8uhTo2V?=
 =?us-ascii?Q?gSMBvhoaKYbegouNDKWQsSNObNm1ZXDEPjSJklB8VwyznW6rMp8SMwJhRqgb?=
 =?us-ascii?Q?uH8+/kRL8HLFlB5Sx7+DCGE99T3koYWSHyn5sAcY6h+7wYD1BQjsPrGZZHTl?=
 =?us-ascii?Q?yTPKDXf4F6mtHttTBT0KCh5Vws3ZT+DQS77Zn6VzTMQv6hmsA/zDYmsDb07n?=
 =?us-ascii?Q?jnqW1v+1+1bGYJq4B+35rHJhFlbZnihjo/fTfIa4MdkAOyoPWfaO?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1f8ac17d-7628-4794-4521-08df54024c3f
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 01:34:55.7474
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Y6/9APKt996jvB44jwmWKLWI8AnH5y4yzeakTSKobjSSZUk1y9xe7HQSXgUn+8Iipo3Bp9P5lHq0aJb8yPds/vyMPMJP52RXKhXJVmTFwCqvlOBbtEZIj8WRI++r7smD
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR04MB7475

On Wed, Dec 02, 2026 at 08:36:35AM +0000, Philip Radford wrote:
>Store the SCMI powercap protocol ops pointer in each registered zone
>instead of a global scope. This avoids corruption for any previous
>zones' callbacks upon failure of a new zone being probed.
>
>Reported-by: Sashiko <sashiko-bot@kernel.org>
>Closes: https://sashiko.dev/#/bug/linux-060984a3-ef4a-4e64-96d3-91788c93c300
>Fixes: b55eef5226b7 ("powercap: arm_scmi: Add SCMI Powercap based driver")
>Signed-off-by: Philip Radford <philip.radford@arm.com>

Reviewed-by: Peng Fan <peng.fan@nxp.com>
