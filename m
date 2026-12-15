Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797339476;
	b=gFSwDVlcQZD2aHtYM8TeGEkcPPyeoaU/nxaj4Co29mKKt9QweZ1ZFNkOgiG9YOWYTJNW
	 IBhAs8wVEgMpEUR5PfCvsZIcoq2kzYdb1yCSYh0UF3Gw/IK7PxEBfNRrBGgg74THa8xJ6
	 +WDZ52G3+5qScpnfdeGq1UTGFxa+QOQtG/1etF5dFn1STeouPks/2ErJxH4/3maottZ8x
	 pRGqJS1IFEeosi/h1ALpYsZ55mr423Y8MikkEqR+jpARPoww+ha5Cas1B2rRJN84+shQ1
	 qLcVtqF/uiFCYelQep25XH/5xi1VfzeDVvSdurZrv/jBP0+q2KaDIFbDfS0eDmu1RAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339476;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=xT5Zw9Yc2zJJjnXVNemyiMApZBDq64plsmvh8etvS5w=;
	b=znfkkV7rJBHt/yoFm1nAA+OXCBVuIknSJXRflZghJEPLgrxHPMRVZ/mZW6xNdPSncNP3
	 u1+Sp/fYI0hoWO+pSvASZHjHRoYAaUni1U8Qj1i1xwAviOPBT2jGQ9ZFzp37DBTe5aH7x
	 FG281W307ijsIwDOqoSH7TVsX14n25FXB5KUQidtKoU1x+QmHSUuj5gfDQKkNC4mX1yzj
	 GmgJsr8jt0V8gf9jx3bETaZjyCR/rrBNFoIr7932UBglM2sfH1l1/WEFdq7+6eaSWF8X+
	 adOienpieCP+Y1coX2IvfRV7ce3hDi7A8hTLlx55Mi3C/IhvzTsxR4ucOKr8KbA27bQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=OapVgYIh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.18
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013018.outbound.protection.outlook.com [52.101.72.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A235606A31F;
	Tue, 15 Dec 2026 12:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A235606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=OapVgYIh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pAnji/XTj29IGHrne468hxvYauaYpQI+vsHp/sl3I0X3hZ/L5mSZ58yxu8WXqifxvEc1XadmMDZlV1miQ+O/H1xWu1HSeIMmUL4Foud2BlSMvH9E/S2FIgQ6glaFHL98ZvbGZbIUtfBlkzDqTUcopBCcdAYJj/z/KeLDwLt3gdalM351i9wqrWHfadphejFOEa+XWJSdxmcUCQDi//pDg131QW4Pk5OE+VN8faoqO1JNjsacUnRrnelzJVXQgIkRZo7kzuH3A3Rqn518nRHssh//7f6dMni1LH9o9qXiMNCHcoB4Jgwls+OWZJV5n76koArpA4IJPZd1wyy1UWe00A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xT5Zw9Yc2zJJjnXVNemyiMApZBDq64plsmvh8etvS5w=;
 b=PsdvHT2Y5AWDUzOZXA4rYbjjA4REUYFgxB/2Nm/kJcckqpsypBK0yMpVh6vYdOq13qplK77oMhGWiwp7hlwP/2wUQZeqYHLe+h75BgRxDV49eFYxVWRQ/6YWCCjTINA++ygPsZGb+I9mouLMObyRpqMWNRASXFxKJp7vX+A4vhSmb/jYVVyUTWWsm4kt74BMnfzzjWyJkQcxLLIRJi96ZmMMHDlY9y1AOailT6hqe4lIJD467c0m/XN+vNXgezFqZv3ANALUhQ//N6uWihn2vAFDH2dfsFXdWQZj94/GPQZjDkBT5zV2oiZ8WT6iNS0b6q1Qx2FLLbpGULwo93ETfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xT5Zw9Yc2zJJjnXVNemyiMApZBDq64plsmvh8etvS5w=;
 b=OapVgYIhSoZAVYHi8OWzM8FwTb6Ge5OVFCrpOxVv/abfcK/BCgey9rxBmxGMxsqQ5r1wLKK5wF3dVva6G9fgWvMWyKePDHg2wvngfatnySdYfKNo6060rSeauTqnE9TanilJ720Pa6GhOrTA1M7/5nr2ATYPhlzg9Od/XREDH2IUdp9gyF9F/Nj+XAaz9u/1AO2Gq1Ymx1Ppta9CQMzaqqirMIBQc60TvlrDRi5IKdKBhY0Gz/rWEqD1HF1ToNggd6E1XLBqysAlp3QlWr0tsAyJrJ/a/0ua+3xlGSgnuyJOebiu324d0RittZqnO7zXntfT7XmC3m5T4lM4P6F+sw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by GVXPR04MB10450.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 12:57:44 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 12:57:44 +0000
Date: Tue, 15 Dec 2026 20:54:02 +0800
From: Peng Fan <peng.fan@oss.nxp.com>
To: Brian Masney <masneyb@kernel.org>
Cc: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>,
	Cristian Marussi <cristian.marussi@arm.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-doc@vger.kernel.org,
	Alberto Ruiz <aruizrui@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	Christophe Lizzi <clizzi@redhat.com>, linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org, arm-scmi@vger.kernel.org,
	Eric Chanudet <echanude@redhat.com>,
	Enric Balletbo <eballetb@redhat.com>,
	NXP S32 Linux Team <s32@nxp.com>, Jonathan Corbet <corbet@lwn.net>
Subject: Re: [PATCH RFC 0/2] firmware: arm_scmi: clock: stop discovering
 every clock at boot
Message-ID: <ayE4arOjczHLGqjl@nxa18884-linux-1.ap.freescale.net>
References: <20261113-b4-scmi-clk-on-demand-v1-0-7fd162097b57@oss.nxp.com>
 <f04dd615-665c-4b29-bcda-f05a01fa5317@oss.nxp.com>
 <axKlnR6Mz6wt-Edn@pluto>
 <a213463a-b786-4168-8f75-5eaef0c480d3@oss.nxp.com>
 <axq565ZBTk5v5yhg@x1g10>
 <95f8c5e6-0f65-4a3d-992f-8a17f4e42f37@oss.nxp.com>
 <ayAN_djozRUDTSU_@x1g10>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayAN_djozRUDTSU_@x1g10>
X-ClientProxiedBy: SI2PR02CA0046.apcprd02.prod.outlook.com
 (2603:1096:4:196::15) To AM8PR04MB7874.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|GVXPR04MB10450:EE_
X-MS-PublicTrafficType: Email
client-request-id: d40723de-fc93-4c43-b355-954df3b90b00
request-id: 2bfb6ff6-300e-45f0-ca73-08df5aab0264
X-MS-Office365-Filtering-Correlation-Id: 2bfb6ff6-300e-45f0-ca73-08df5aab0264
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|19092799006|376014|7416014|22082099003|18002099003|10067099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|261009221227099003|6133799003|11063799006|5023799004|4143699003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
 a3nhXFCXqH2rakx6rsV2Q5J+3rqm9ofBnIVpzO/wJdoxzYspt/GoCXvvvNwYg9RAxaCiqOWhVwfUxAFWHRXylsIezFgOeO5U4csz6/bva2iiuYNew4ifaxeY+q3rOnyx0zucN4m52ceR5TPzPJ7GVgS9QfonxJhKA8fJrkE30m2SM0LoD+RkNYDGtj8tJDlwJYg6tgt6OBR7yagAiiOyiZrZWnBGmdbLRzpXfEZQzLO7ds7iCcHYFyf3erlDLfrAhJYnSawo6dpb+7o4m6k5cNJ2wL63kNAzncqaFLAwLtlgElhJSELJqqNlaYp/NeUyhPUAHE8EHKiWqheNJk5vBZ7sTni7EtqomjCJElI5irMTbY+n4k4blMCBIFdTRgpBK6uhcOnIeYA9Svy2Cllt8e3MwcTTYtfhXiBaCEL+wIaIGbNxE2A7nvrV2cs6cQN6rko9JbJs3KKPAYacNoGY6lUTLhv3hgJKDaltzhJdF8y4NP8qWjukAVpjzfMJymPvu+eUWNP9uUg2lIBz19zfrvNqRMioERNZ3ovCTfnXJ2Y+yxWcjh9vA2mrBVEC718E16EgFnMkFqwNEe3SLDv0yvENbgwGQSaeIMjALLHqgIvU1xKNEmOtA9Tr03j/Mh4+
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(19092799006)(376014)(7416014)(22082099003)(18002099003)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(261009221227099003)(6133799003)(11063799006)(5023799004)(4143699003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?wxf9m+jzENGna1gBsQsmt3oloymWgS2acZp/qqxj2wJv/eI2fHtU4GrhBt4X?=
 =?us-ascii?Q?RdyyI6PKmzGROkrXCZGUGDzrkRzuowyTggyCq8z5CbJnErIRIBVvZou1LyeY?=
 =?us-ascii?Q?trfrLW3VlY85rrW6IYI3EugvhQ+RrjWb7CbtFTG3fGfq0bvemnk03rS9cI1X?=
 =?us-ascii?Q?CC1wfxWTCabQlgqFvgodvYkH4IKaUFWij33f7VOOWwRG4bVZ6Qomtd8YuVkk?=
 =?us-ascii?Q?EHtz/GYtKA5AAIlof6iflwIM/4AXQA4NxRnwSH0d7/j+HQcKl63s6keK0ZLc?=
 =?us-ascii?Q?U01vX9fSUltNg1kz8m2JM/IU0Iml8Af6gMZBWve3nzBMJF7eMwcB04K8UAAx?=
 =?us-ascii?Q?njs+nR9T7daW9LWuLv/kYEqqN0JF7urTbAflNG6+V5kSCKnMur1V2SUMw1dI?=
 =?us-ascii?Q?vMljoOfqHKPSzEpl8N/oHopJwOvWQhZ453dYy2XAZJOEgr0iEgLZYFWMFO6p?=
 =?us-ascii?Q?SjU8PMRlnIkE4UA8rdEdr2sy9RcTs7wZ0pos0h40138+qDo812dGi5Rm8SeV?=
 =?us-ascii?Q?Q4uasA9gGsmvIYrAXinkO3YMW4jdTixB9KIogS/F3qvkR9tiUqT8mWVgx5Yu?=
 =?us-ascii?Q?A6dILO5oGmnfWTa2OE68oZ+vR3D7wu8BYogChVjKE9b/lD6vv8shThzQtFlu?=
 =?us-ascii?Q?swu7UcvsYpCoF/q6A6gZvVXSj6aHvtJnvge2JuFlQTYYDnUPo3P1+bPVj1Wd?=
 =?us-ascii?Q?jyTzLpacBqfo1lEoF1hKij+dxj/vLskVmUuITMp6O9eHvxDb3uQvZlnPDRne?=
 =?us-ascii?Q?ZwR/mx4RHWo2BYeItyq6rOd6y8mH6AUkTscqa1MGcgMu2fh+EpMSxzUoINJp?=
 =?us-ascii?Q?8zYuOuHW3BKS62I6X1piF0ZjxEvphpoAxEXebnXixDT63/jatXNpbdood4Xh?=
 =?us-ascii?Q?6CQ/cCmv65x1C4ACFvZ7Cfx54b95f+RlFL1Z82BUcHXJa88pqaROhab6dQPg?=
 =?us-ascii?Q?ZJWbinlClqlt6t5USw+mEnTy977LA45qtSrU6Zisq2/3RQJx6WygnJqf5eG+?=
 =?us-ascii?Q?LeaR+Thv+FzffZWWdJkgMa+P1mVsNibmpYYIdJSZ0yXrK3r7vbZZ9BaNGdNb?=
 =?us-ascii?Q?pytp7eHsDia57OtckW/9At3tuglmd2h+JJpsMnw8EbhblX+HaKtVl69jpc3p?=
 =?us-ascii?Q?TszHJiZBynvW3Y8LxYygGSZuufxYNLDXeaTuqgQ+xzgEX6ap4xGwsT/Fh4IK?=
 =?us-ascii?Q?KzztYZJ6yczWF1iBwCyuYUKhR3PT5MC+NGcT3vjL8xmHsedLDFVCaaBufNmM?=
 =?us-ascii?Q?KAVvCjvIPlk8ZJyChxzHy/a3+DAUS7Z8RAtTSm8Q6XrJwQ0xxSP1ovuNKO/U?=
 =?us-ascii?Q?DlOe7NqxXbN5jA+k7wDGn6bDty3ZsjnoObXkUOWSHdKjfZg6mKIDtb7cQDCT?=
 =?us-ascii?Q?GVeIEiwWWPvSFFtiZx9HEKHJls3SoECbu1WNdH1YHWy2a43sg3l50s0bVMmM?=
 =?us-ascii?Q?yIt+I3YZIU7Gm6k2HfxLNIzxxKNO5sycTbXvlTyoyAgPbvO0iyJgKsT580FK?=
 =?us-ascii?Q?pXYF1aeG9TMVo0aqDVQdCGhINO0Fkdh0TvHLiHvgtsaTXnPmyWlo+iCTaSBM?=
 =?us-ascii?Q?fSTc+SSQAJmbOS60/iPVwJmx2LBKQuSucZ0pPnBOcy6QA57HKIfLlpjbDeiE?=
 =?us-ascii?Q?R8z2aSokMHfndvImu7/FIdV07Q7Tw3BePWK+/4WndvIOM5nFJFAsZlJJWzIc?=
 =?us-ascii?Q?BVcnIOlkptdnaKbJkD7YL3Tozh24BgLqOVJ9WkR+bfRdhGfdz0Fc+y3FlJZ7?=
 =?us-ascii?Q?bBnaTsNeIQ8mKJpbK4bVbY/q0Ew0yqP8aVwS51+z2KxbwtO1DnOy?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2bfb6ff6-300e-45f0-ca73-08df5aab0264
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 12:57:43.9725
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: o3JS8g6kSyi9ecPBpJybYCDCO8zr2OAWX8k7qf89YjRP74UfpQTfNgeEENylowuSxxVH7hgAX7A+eJnp2zmyKvs24tMwPK8hcwmI35N1fpSR4+CmVlltFxrNjt9I7pW0
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10450

On Mon, Dec 14, 2026 at 10:40:45AM -0500, Brian Masney wrote:
>Hi Ghennadi,
>
>On Mon, Dec 14, 2026 at 09:18:53AM +0200, Ghennadi Procopciuc wrote:
>> On 12/10/2026 4:40 PM, Brian Masney wrote:
>> > On Mon, Dec 07, 2026 at 08:26:28AM +0200, Ghennadi Procopciuc wrote:
>> >> Thank you for taking the time to review the series and for the feedback
>> >> on its intent.
>> >>
>> >> I agree that the SCMI server is supposed to present each agent with a
>> >> per-agent view: the specification requires that clocks an agent cannot
>> >> access are not visible to it. Combined with the requirement that clock
>> >> identifiers are sequential and start from 0, this means the clock IDs
>> >> seen by an agent depend on how the platform is partitioned; any change
>> >> in the partitioning renumbers the clocks.
>> >>
>> >> On heterogeneous SoCs, a hardware firewall is often used to split the
>> >> SoC resources into multiple domains, e.g. Linux and real-time. Users are
>> >> free to decide which peripherals each domain owns, depending on their
>> >> needs. For example, in one configuration Linux may boot with only the
>> >> console and storage, while in another it may own the entire platform, or
>> >> anything in between.
>> >>
>> >> On the other hand, the clock IDs are referenced directly in the device
>> >> tree, which is an ABI. If a strictly per-agent enumeration were used,
>> >> the IDs would change with every partitioning, and a single upstream
>> >> device tree could no longer describe the platform consumers would get
>> >> the wrong clocks or fail to probe, which can leave the system unbootable
>> >> when critical clocks, such as storage or console clocks, are affected.
>> >> Building a dedicated firmware and device tree for every possible
>> >> partitioning is not practical.
>> >>
>> >> Given these constraints, the practical choice for such SoCs is a stable,
>> >> system-wide clock ID space, with access restricted according to the
>> >> partitioning. This does not have to break the per-agent model: clocks
>> >> owned by another domain can remain visible as restricted clocks, where
>> >> the agent can query them but any attempt to change their state, rate or
>> >> parent is denied, as reported by CLOCK_GET_PERMISSIONS.
>> > 
>> > Putting the ID issue aside: The different configurations of the SoC
>> > resources will need to be described in device tree with a series of
>> > dts / dtsi / dtso files. You won't have one single DTS file that works
>> > with all configurations.
>> > 
>> > Bringing it back to the ID issue: The issue for SCMI right now is that
>> > the clock IDs need to start at zero, and be contiguous. How about if in
>> > the firmware you gave each agent a virtual clock ID that's stored in a
>> > table and is stable for that configuration, and use that virtual ID to
>> > map it to the real clock ID in firmware? Then in the relevant DTS files,
>> > you can just include a header file for the clock IDs that are relevant
>> > for that particular configuration?
>> > 
>> > For example, take a look at arch/arm64/boot/dts/qcom/pm7250b.dtsi: It
>> > uses PM7250B_SID, however that's not actually defined in the file, and
>> > is defined in the files that include pm7250b.dtsi.
>> > 
>> > - arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts sets it to 4
>> > - arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts sets it to 8
>> > - arch/arm64/boot/dts/qcom/qcm6490-idp.dts sets it to 8
>> > 
>> > So you could have different .h files with the various clock ID
>> > configurations to keep a stable name in device tree, and allow the IDs
>> > to be different.
>> > 
>> > Separately on your cover letter you mentioned the clk_disable_unused
>> > step and I have a patch set to improve that.
>> > 
>> > [PATCH v4 0/9] driver: core: add a shared sync_state helper for clocks, interconnects, power domains
>> > https://lore.kernel.org/linux-clk/20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com/
>> 
>> If I understand correctly, your proposal is to use symbolic names for
>> the clock IDs in the common device tree, while defining their actual
>> values in configuration-specific header files.
>> For example:
>> 
>> s32n79.dtsi:
>> 	uart0: serial@4a030000 {
>> 		compatible = "arm,pl011", "arm,primecell";
>> 		reg = <0x4a030000 0x1000>;
>> 		clocks = <&clks UART_CLK>, <&clks UART_APB_PCLK>;
>> 		clock-names = "uartclk", "apb_pclk";
>> 		status = "disabled";
>> 	};
>> 	
>> s32n79rdb-variant1-clocks.h:
>> 	#define UART_CLK        0x9a
>> 	#define UART_APB_PCLK   0x9b
>> 	
>> s32n79rdb-variant1.dts:
>> 	#include "s32n79rdb-variant1-clocks.h"
>> 	#include "s32n79.dtsi"
>> 
>> 	&uart0 {
>> 		status = "okay";
>> 	};
>> 	
>> The header would define the virtual clock IDs exposed to the Linux agent
>> for that particular configuration, while firmware would map them to the
>> actual hardware clocks.
>> 
>> Is my understanding correct?
>
>Yes that is what I am proposing.
>
>> If so, this means each partitioning configuration would need a matching
>> device tree and clock ID mapping. It would also mean that the clock IDs
>> defined in the upstream device tree could no longer be considered
>> universally valid across different firmware configurations. Instead, the
>> ABI between Linux and firmware would become configuration-specific,
>> requiring the DTB and firmware to agree on the virtual clock IDs.
>> 
>> If this is considered an acceptable approach upstream, I'm fine with it.
>
>I'm not a DTS maintainer, but I suspect it should be fine since this is
>used elsewhere.

Please don't. I understand that current clock header is in dts folder,
not in include/dt-bindings/. But we should take the clock ID definition
as stable when the silicon is production ready. And future firmware
keep backwards compatible.

Thanks
Peng

>
>If you didn't have the clock ID issue, you'll still need to have a
>series of dts / dtsi / dtso files that describes each of the available
>variants. I suggest figure out how you'll do that first.
>
>Then at the leaves of the DTS you can define your virtual clock ID
>mapping.
>
>Brian
>
