Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796697498;
	b=FlaY3xc7iKdDzYNIjWZ/2BDJwrUTLfkWvHhIPZL1yN6xPtwZgZNVtaJaFkXNHwfV5MZX
	 scpU/eX2yqvTV4A9KvpF6ZMZssTR9cc8GxxKxYnhTHYBZsnSZ5ZTQly1IB25Jr2cDMGhn
	 pzLZLafY/kOufTkf741E7IMnvUFdMaQgjvfiCl1iJ3H3wfqG7esmGExUUZyxxZvgQd6CK
	 T8dbnA6dmEOxtqbFvDIpyABEDrtcZa5ewT0+8exqC4xZhFnlwqT+1Lc/p6x1PnIW3XPmN
	 2nR2AWXNBPCVmzTWAu5ZLEVrp3w/zdi7RfPx8GD0mAbcXpQINsauAPSN2cX6cBjVz9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697498;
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
	bh=JigY4iXu6TdwoL/nMi0aBZBGJ/EXcjPCRv1TdNx/feA=;
	b=be69kALfdcAjRwACGBlBBqOiUZRl3U2E7UJzaQytOs1759Ovau19SjPw4qY3eoRVyTUL
	 pvQ0W0O6QN5baTH3YjS6Ww3Q/EHMxxXBTqs3Yx0jdA0VM1aG8nsVbcNP7NErBh1h9Svlq
	 xT90DbvYmBpLCXXf1EXZzsSYTJaRzQ5vP7M9sTr9BM54TMyfOgjxRhojsUVCNj/7uUl/0
	 IkCMEQ1eTI3YICeDkokajw6o5lwGmsIGZfScCDKgqaTCHFTZrq6R856MwtP1JBYet71Th
	 dWSHzBhUeHPbSP2zlUd9+OfVp7ENFhPmFEz/bJkimKVDxHT+1ntp3KQyF1vo8uYpviQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Z1724u3f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.37
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013037.outbound.protection.outlook.com [40.107.159.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8380606A333;
	Tue,  8 Dec 2026 02:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8380606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Z1724u3f
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JY6crF/Q9dWIO5wmhdIRDjsgxqLyL14ii97h+JLtda6FgTCOtcPNBr6nuNOnFcjLi6tuBl5zGXVSMnz35MWK6WyRPfA7vaVh4D3NUafRKg6VgpytLTdLlC4KE98gTIM1NgbiAkJifwJwzf/5hxXYBzLTtdkopiHWbw3Aht9+f2QLt8ztALd0OZT7kmDk2joV2QUVohU5brIOYRfMO3EhqGwc7EC4AFJKD7VJwoJMT6ZFAtXLX4wXLogYmCCm3H/pw1RRJj/5z35jGEIGaoDVYCZGHwzwCFEKly9uQMMx4dmfnhGypC1jcu2fjk9kItA46rPVL1+1jlLhb6XN2KrNog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JigY4iXu6TdwoL/nMi0aBZBGJ/EXcjPCRv1TdNx/feA=;
 b=J5UHPuJGnYEP7KMFEEg2Gf5beyiyRf8nZMeGPIwE0simiqywOn8px3ZXzyoGoBv/vqqkTrSbOuM0+8O6FNiWf8Pt2qYoIc3vKwxXj7nAMZvFLSEteTlhSd92rX/DhEjUQlh3Kw6qHYvJyVjoZe/+ZK3EOPieIQjVq1jfwSxcr1igISCuTjHMcYexWfYdmD6Ku2Kdp08jE2R4yDRSBNieHKJxGK9o9LIUwH7a6Rvk9LnfJKuF5tNNzMjwv599j2eqJV7nhSnXOYKXZ7HXySn+wPYa4py0eCJS2vkuCpmCmTCXCif3FViWMLiHluzZCfCOF6DbR24IewdP0y9QxNPkaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JigY4iXu6TdwoL/nMi0aBZBGJ/EXcjPCRv1TdNx/feA=;
 b=Z1724u3f0GemU5FrMMk0d0Q0fEmr6QX/IftArWAqLreu9Lui2IXCGoa/s8excP6BKadY+EjH8N5s6t7XQeEJLi5SA7eSLhFSqGFOCHPtv2xnSmIO8UdQ7BtvufhyApAMfDLn8BdetOoYOyg91X1wCYdvZPcxwoa0hq7MsnZj+rAJRpU1xNg3E8FnXAvW0cBO1xeKgC9HOSCXE/hmv7jzE2vvPkkB7RGCnTEXEMoalg7WkVtuAn54JtN5Atgm7SlAs2Xyx909WLuqqwlYYGyIZUTG5HDuFew29wVWbmALOkiYstPbYcJLk7LDBHJKG0XSacO/tCY2NAACfIw8YFdtDg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by AM8PR04MB7891.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 02:38:14 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 02:38:13 +0000
Date: Tue, 8 Dec 2026 10:43:27 +0800
From: Peng Fan <peng.fan@oss.nxp.com>
To: Cristian Marussi <cristian.marussi@arm.com>
Cc: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>,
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
Message-ID: <axduz98/+xYxvP8p@shlinux89>
References: <20261113-b4-scmi-clk-on-demand-v1-0-7fd162097b57@oss.nxp.com>
 <f04dd615-665c-4b29-bcda-f05a01fa5317@oss.nxp.com>
 <axKlnR6Mz6wt-Edn@pluto>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axKlnR6Mz6wt-Edn@pluto>
X-ClientProxiedBy: SI2PR02CA0032.apcprd02.prod.outlook.com
 (2603:1096:4:195::12) To AM8PR04MB7874.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|AM8PR04MB7891:EE_
X-MS-PublicTrafficType: Email
client-request-id: bdfc7eb8-21b5-4e7e-8438-eee77d2c11bd
request-id: d11414d5-ee23-41b0-e2d8-08df54d44e82
X-MS-Office365-Filtering-Correlation-Id: d11414d5-ee23-41b0-e2d8-08df54d44e82
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|19092799006|10067099003|261022105027099003|56012099006|261102123227099003|261009223027099003|261026140227099003|261028144727099003|261026121527099003|261021121427099003|22082099003|18002099003|5023799004|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
 2U1w0yJfrOAutnEExWNFy6z75Pi/SxSEID5uRv1Ym+2GTZ7Ax1niCwhD4jXAgUmQQW9wrrkVCnHRoSmeF/B8gPAuWEtlpGTIa91dv0txBonNP1dpOWbjuNl/egmJEDAoRu9WVaj6kkiZzAPeZHyk9B3BMvy3ayuk31IrRYDQHqzH1KFRysjJuyXPksm+xS11dJI9T7hyYXAoyZqZsTA8wn4TGzmSDfz01ZxDowhFjqQ5Fslc2fV7YnGWdnQeEGjBqK9DYzjw61hjzk/ZTFDf7T9qoJvr6BR6rC6ex/eEW2zxfK1abHhOu4nbnsG59h0PJvrMip7pdEWnjua+qfi94tz2VvUrE3eC+YOiALXWJkOWjRIq2Ahf3LVURE8v805LE20Zs+z3ttWLt8cvW3cukZUwYwIo9jBVAE3lAMjYIZOqwcPE8Jc+Oo9tz42cghU6rWmhH7oqv5GPpwOcQhDmFX3BCPrWgoz6xYAOygMPyc70KxHDkNElK0vuFBspMZdwOdArf9cD8XzBLLXoufohy2o+v9jsZRUajoRGzSaNAUzqDj3oE7kU2MvX1MT984kLm0KzPdApwN81UKOFWSr8gN+V7QTas700sZMr6fIvRSUUvZ4vkpZoTZVWK5a1DZob
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(19092799006)(10067099003)(261022105027099003)(56012099006)(261102123227099003)(261009223027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021121427099003)(22082099003)(18002099003)(5023799004)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?Kafofx/WgCFeBLk4IMrK81r1urZsmXmTlKAQx4Ea/KLIzZ/968/lZXSkUJm8?=
 =?us-ascii?Q?SUVlDaBRGul8Y2pr+2ThgbuXYrBpkTybiDK+H4SSrw1KpKJWSNs3Dzl6t9ci?=
 =?us-ascii?Q?7gJA8lV09ZVv451HsFHDZF2ocDxqJua1FaURlHNfJzkwb76V1wcoWJa0Hic9?=
 =?us-ascii?Q?0mkHQZGjcdjtPs5irmJJcmczRwFjvpYHcKkj6IYPaEuRYCtlCUhOt5pD4dE6?=
 =?us-ascii?Q?H8+bFdrJzUT52exkiKdZLdIK3LnY573Ct2AtZ+UicXGc1WKyA19fEL7sgyBX?=
 =?us-ascii?Q?oap/VcLHBhWZkdn10IHn1VHXZDJn68FIyANEnpoB9JBJADWKfWaJPVtFvlKf?=
 =?us-ascii?Q?c/OUHeQ7ZKX5CcL7DUmS6X3nARHYidSnReBP478ElI1fP8NUi/fsMZb+EvK8?=
 =?us-ascii?Q?f5YPIso97vZrP3K1Khb7QCGKwmwgeoVLg0VGT47fOJjo3ym3+n0jcIoB98wx?=
 =?us-ascii?Q?LTXgk1sMrCQrJVNXiaM2TPjlRWB8EypSms/o1dOMeCAZccjnHTdJCr2eGTNN?=
 =?us-ascii?Q?n3RrbSlzRkFCTsKKsTHWOnrXKLMtE+tMZGteOiUr8KgmHPtz4+3PoOWtnSmK?=
 =?us-ascii?Q?m87AWbPIvfaIgHSyGj5oyjrgiAjIGgSzPD9ft+NTTDk03x/shSpiprccd7iP?=
 =?us-ascii?Q?BFJQxzmHrf/cq0S8ujR73qbvRt6WE+JtxIb+j+v+6Rh4WiatGzLG8Ok1dffA?=
 =?us-ascii?Q?K/IfWMw5CjgUsZhojI/0SPjeVrCWFNkzhKosxZDQfRitFxpkEI11/OK0m0Lg?=
 =?us-ascii?Q?Oh4L4RT0nMpOchdKS6y+fYDYvYdNA0ir5RdD2vHqkgEDKZR5qIj557DJ5jck?=
 =?us-ascii?Q?dP6h7k2ycFDj6IBHGxczl8Tap6EakXkQEPK4NUaIGgfMF0X6jVBwQhfnE1KN?=
 =?us-ascii?Q?9K1XE0ZBwalwBvngIqDm2uXdubK0AbfGKcpF/16oNSSsZfri3K833anSM7k6?=
 =?us-ascii?Q?17JeQjZ+BkVBxcDEklPmo0jTDqt4ZOcZPZ0WGWohut/f1I9veNitQUMi+U0/?=
 =?us-ascii?Q?h4NAPYmfuQ1t7ykTh4T5NCLAS2PpLi99MzIwvH77nwpNwhQlW4h1LpnFbKg5?=
 =?us-ascii?Q?EHMkSiC+zyEaHxhc/WSl7c0YlLUa959RaNLsWsikVl0TjqP/S+6pMHpSLFlY?=
 =?us-ascii?Q?JsSK1a60EFqlEgzYSAwgxy52b17L8YlgnRAcQkeF5NI6jYFFdhau3mu9W4rh?=
 =?us-ascii?Q?ePOOXoc1hCgraHJ9scsyXKpWsPi6rQiNhFvF3tKxXnWq9VA4eh8HbCGw0qy3?=
 =?us-ascii?Q?hAmbw6UxPVOGxVumeaBteyjatrGM2ie36WDde+bGZyIC3lssa0cMyNpINzvL?=
 =?us-ascii?Q?vLXbX8hXhfLsQ1nkxSVMWZD7QZqnJZA/jMM8tJOG/PDeGTwB9vYGF/Jl9e4Q?=
 =?us-ascii?Q?agRHcBZw6tMdWSUxTClEdRJOeSIm9/9aZT4KEAQpjADoCNsKXLZtKXffNVi1?=
 =?us-ascii?Q?UIuTy8eHd6IC9zbyq4kXa6dKCS798UT9DybzD28vO2Dygtv57rb74MOW8FV8?=
 =?us-ascii?Q?DzteSh9cE9jkuRIMSrwTUv3XvmKneB5MWk4npz8Pkcrf4AEZvZynuyUdRXXt?=
 =?us-ascii?Q?oreBfW5HFjxfNyLQNP1KtwM8ggRXyoC2bBpZlZL6py8vh47oZO69APv/+CQC?=
 =?us-ascii?Q?bUbzf2GrVMhC1Y7rxLfzCM2fGqfnlBO9BCxMUU/Vtu/NyyNrIdXkQSXGjuWN?=
 =?us-ascii?Q?4n7o5ltvI9x2SF3jraVvOAsCFBQQnom1HXTz8HGiQ5PD6ZBktNck2YwoZWBx?=
 =?us-ascii?Q?hfpdBFWE1BfDJ1ANN5+P/RXfeOzcVuRsay/mcrXO5HbA/U9FgdYH?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d11414d5-ee23-41b0-e2d8-08df54d44e82
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 02:38:13.8314
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CfEGkS6URlb6GV5QJGQ4O8aNsuAlxcJ4lihMEg1jb8LpwSIt7zk0UJavKsK6Pjoq6XiS7nuKmID2g0kC9NHyb9YGi6UFiDHvN6odsruMmHSb7F7Xusxt52fl1NELZp7Z
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR04MB7891

On Fri, Dec 04, 2026 at 11:35:57AM +0000, Cristian Marussi wrote:
>On Wed, Dec 02, 2026 at 10:04:15AM +0200, Ghennadi Procopciuc wrote:
>> On 11/13/2026 3:27 PM, Ghennadi Procopciuc via B4 Relay wrote:
>> > Hi all,
>> > 
>> > At probe, the SCMI clock protocol and clk-scmi discover and register
>> > every clock the platform reports, whether or not a Linux consumer
>> > references it. On platforms that report hundreds of clocks, this can
>> > add tens of milliseconds or more to every boot.
>> > 
>> > This is sent as RFC to get feedback on the direction before a final
>> > version. The questions are listed at the end.
>> > 
>> > The problem
>> > ===========
>> > 
>> > For each clock, probe sends a fixed number of messages:
>> > 
>> >   - CLOCK_ATTRIBUTES, in scmi_clock_protocol_init()
>> >   - CLOCK_GET_PERMISSIONS, if the platform supports it
>> >   - CLOCK_DESCRIBE_RATES, at least once even with the bounded iterators
>> >   - CLOCK_POSSIBLE_PARENTS_GET and CLOCK_NAME_GET, when applicable
>> >   - CLOCK_RATE_GET, from __clk_core_init() at registration
>> > 
>> > The total cost is about N_clocks x messages_per_clock x message_latency.
>> > It grows with the number of clocks the platform reports, not with the
>> > number of clocks Linux uses. Three properties make it worth addressing:
>> > 
>> > 1. It is paid on every boot. The result does not change between boots
>> >    with the same firmware, but nothing is cached. Every cold boot, warm
>> >    reboot or kexec pays it again, and so does every VM that has its own
>> >    SCMI clock provider.
>> > 
>> > 2. It is on the critical path. scmi_clocks_probe() runs synchronously
>> >    and registers the provider only at the end. Every consumer of an SCMI
>> >    clock waits for the whole set to be discovered, and through fw_devlink
>> >    so do the devices that depend on those consumers. A storage controller
>> >    that needs one clock to mount the root filesystem waits for hundreds.
>> > 
>> > 3. Most of the work is for clocks Linux has no use for. SoCs that run
>> >    several agents or partitions on one SCMI server often report the full
>> >    clock space to every agent. An agent may have only a dozen clocks
>> >    referenced in its device tree, and may not even be allowed to control
>> >    the others, but it still discovers and registers all of them.
>> > 
>> > clk_disable_unused() adds to this. It walks every registered clock and,
>> > for clocks with an is_prepared op, sends CLOCK_CONFIG_GET for each one,
>> > including clocks Linux can never disable.
>> 
>> Hi Sudeep, Cristian, Stephen, Brian,
>> 
>
>Hi,
>
>this seems to me in general a good optimization for a known issue in
>the scenario you described; the concern, and the source of never-ending
>debate around this kind of SCMI issues, is usually WHY the FW is exposing
>such a huge set of clock to the SCMI agent for no use ?
>
>Ideally the SCMI point of view is that a clock (or any other SCMI
>resource in these regards...this has really been raised before for other
>protocols) that is not supposed to be used at all in any capacity by a
>specific agent should be hidden by the SCMI platform server from the view
>of that agent, since the SCNI server is supposed to present a per-agent
>view of strictly the resources needed by each agent....
>....this has been usually ignored on a number of FW implentation to
>ease the implementation itself, but is means basically that you are
>presenting a set of non-contiguosly numbered IDs for such resources...
>
>...so if we are gonna allow programatically such partially out-of-spec
>behaviour and employ this optimization, we have to reason about what
>could go wrong while doing that, since most of the protocol enumeration
>logic across all the SCMI stack has been originally written assuming a
>set of contiguos resources...I am not saying that is necesarily broken
>all over the place but it is worth considering...


Geert Uytterhoeven is developing an platform layer for R-Car. I think
that's what SCMI tries to avoid in the beginning.

https://lore.kernel.org/arm-scmi/49bf6352-311b-47ac-bdbe-18785a5e7c8e@app.fastmail.com/T/#m120a0fd5535238a28be669b035ebb3801b515f38
Unfortunately we encountered several issues with this:
  - The clock, reset, and power domain IDs are not stable by design,
    causing DT incompatibilities.
    SCMI requires that the ID space exposed to an agent (i.e. Linux)
    starts at zero and is contiguous.  Hence any change in system
    partitioning (Application CPU core vs. Realtime CPU core,
    virtualization, ...) may mean a renumbering of all SCMI IDs,
    implying a massive change to the DT.



So, Linux should see a fixed ID list that survives different partition
setup. Or pre-Linux loader should dynamically update DTB(not good).

Regards
Peng

>
>Thanks,
>Cristian
>
