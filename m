Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797232744;
	b=GqhOh1cOqb/nHGSHmC8DtLt3VB3pROrTiPY7asciqBsIzvG7L8OxuEY6anS9jm9eoi+H
	 /wZxQ+o5E+lEe+zbBscOfszy0HnFco6e3C6yNSiPrdZLynICDYNkvhQrlbNz7iWnXAYeq
	 o93PI3dxYGOFQOW62X456UdA5MWkgWXb4TY/+xJpQ0R6cSG27bPlq5fwDekpzRlxxC52u
	 hIeK2HCkU9PwXH8buCEw1UvAGfgnlZZ0JW7bxcZ4afpN8l9xuIYV4RWSM7jAcucH4oY10
	 uNFAtm+8Mw/F6o5DmH5B99pkEeOrZnBEYOtU9phbibICowxJr3z/ygdzh/a0SU50QQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232744;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SharedMailbox-RoutingAgent-Processed:X-LD-Processed:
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
	bh=jf6P3kMypWBdYUJ0qCQdz74izp2+NE9XEv65ikuB6Os=;
	b=4rHZicnVI/d9ROmnehEQswBPn8LLFF5BpxCYKToCdUvg2WPcdvLaBc2D80SJcozJRZsG
	 /ln3RI0ZL51TQ8EuTkvn0rFSVk1swiROvQc2wb9DUZLVEXzLM9/ByvcGDz+W2mFVn7IxR
	 kiKgNZ6olJqVMyUANotbEUoU2c/aoK1yrLWwCgqoqLCcisaSB5bmWXJo7v/u2b4TU3zUQ
	 RE/vQSzu9iMcO79GRNNd6ty3cKMNukAPZ+x4G95HqmY7aSBYVDnjeSQeDv4JAeq+P1Uce
	 0bizRmlBc9biQ7TaMh5wxWoaP0nb1HpWHa9mSe3ZPva4jm1U0aFv4u3aKlTOXWDvkcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=FGILZZ1x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.23
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013023.outbound.protection.outlook.com [40.107.159.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A301606A334;
	Mon, 14 Dec 2026 07:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A301606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=FGILZZ1x
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oAgm5IRdPu+dhN5ekSKdFQ5Kl+do0Ew6gVTtzPQuhaGKueH2+ykRhJWlRuZnmne5qtAbafNHu2BBZBuvi24BXzg3QkujRphDIQhuA5tzpPxn+NwXieiMcq6dhHVyQPols2BwFmUD06ULx65a51R+yOYXsGdPS+4WxssnCtJJLrVZFVS8jsKouK6Dy9VWqsZBlxhz4hnLYyy9NcT6MJAGqwat76zmZYQn5N/Z9FNDmi8v830ISZd0Sa6MuUJmjk0dycC84i1XceoyizmUbrpi0c1DbCau2nEG4+fenAotILbOw0prdysqIkb0ZOI3i//RzaouwNkHY/Oq9Y/HLJ2yog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jf6P3kMypWBdYUJ0qCQdz74izp2+NE9XEv65ikuB6Os=;
 b=QD45QSaF4zZwXO6zVv3zMlYcrnt6ntr+VkiPFBfasTlVcYocVG+UFaPzyO3FC2Otcu7mkLvZtKuH/TZcX6qA5mqBxew4TplFv1HDS8cB55ZO8bNvjkQW5P9I6lDgFI1DGiVbvIRwcz4XGvmRDaEAGtIFpJcgpPXekDDiGSTDcLhMxxJutvdGCf5CKWW0aKWXl0T27yJ0gF4EJy7hmVP4pfF3xmQEgSkEpSqBMieyeH4g96uuK0/9rc240MHnjQ4MnCStgx11gfl1kyj8i1V0QJSq/+UB/6FJNTOY0LQIE8ZueqodFi0WE+znhPxSIk58GZFPO4CZHBKN8YIv67BYRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jf6P3kMypWBdYUJ0qCQdz74izp2+NE9XEv65ikuB6Os=;
 b=FGILZZ1xe2PddWtmJkDy3vyq/Up04e8CUE7QtmOX2+cpdLms6zEPu2FcltTIqMfRFfIZQB+/iUwbLZfzZ+G9K4Pa3KGQaGBEKARaG47M04EQ6XuHDtxODfoA6nFr9T203tRxrvcmdixgN5kOxzLFS3SwxzaRoETYcsNwjh8X89wRzUWDDK3dWJzh2+CkBng+1g0lr4IzpKlGwNB0AScjTv8vVj+xQFohQWpwb3v1v+JWlBmkWPdvlZamgakFqbzD2jR/1LM2uZc9E5DcmjMVF76C8FdHPh54pLAwym6B/N/nY5XDuwhLNm2Fdlf47+BbSdAlBvadAATq3uKOnbYpgw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AMBPR04MB021426.eurprd04.prod.outlook.com
 (2603:10a6:20b:78c::16) by PA2PR04MB10448.eurprd04.prod.outlook.com with HTTP
 via P2P; Mon, 14 Dec 2026 07:18:56 +0000
Received: from AMBPR04MB021426.eurprd04.prod.outlook.com
 ([fe80::1cb3:7fae:cd68:6de]) by AMBPR04MB021426.eurprd04.prod.outlook.com
 ([fe80::1cb3:7fae:cd68:6de%4]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 07:18:55 +0000
Message-ID: <95f8c5e6-0f65-4a3d-992f-8a17f4e42f37@oss.nxp.com>
Date: Mon, 14 Dec 2026 09:18:53 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 0/2] firmware: arm_scmi: clock: stop discovering every
 clock at boot
To: Brian Masney <masneyb@kernel.org>
Cc: Cristian Marussi <cristian.marussi@arm.com>,
 Brian Masney <bmasney+clk@redhat.com>, Sudeep Holla
 <sudeep.holla@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, linux-doc@vger.kernel.org,
 Alberto Ruiz <aruizrui@redhat.com>, linux-arm-kernel@lists.infradead.org,
 Christophe Lizzi <clizzi@redhat.com>, linux-clk@vger.kernel.org,
 linux-kernel@vger.kernel.org, arm-scmi@vger.kernel.org,
 Eric Chanudet <echanude@redhat.com>, Enric Balletbo <eballetb@redhat.com>,
 NXP S32 Linux Team <s32@nxp.com>, Jonathan Corbet <corbet@lwn.net>
References: <20261113-b4-scmi-clk-on-demand-v1-0-7fd162097b57@oss.nxp.com>
 <f04dd615-665c-4b29-bcda-f05a01fa5317@oss.nxp.com> <axKlnR6Mz6wt-Edn@pluto>
 <a213463a-b786-4168-8f75-5eaef0c480d3@oss.nxp.com> <axq565ZBTk5v5yhg@x1g10>
Content-Language: en-GB
From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
In-Reply-To: <axq565ZBTk5v5yhg@x1g10>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AS9PR06CA0444.eurprd06.prod.outlook.com
 (2603:10a6:20b:49e::14) To AMBPR04MB021426.eurprd04.prod.outlook.com
 (2603:10a6:20b:78c::16)
X-Mailing-List: arm-scmi@vger.kernel.org
List-Id: <arm-scmi.vger.kernel.org>
List-Post: <mailto:arm-scmi@vger.kernel.org>
List-Help: <mailto:arm-scmi+help@vger.kernel.org>
List-Subscribe: <mailto:arm-scmi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:arm-scmi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:arm-scmi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: AMBPR04MB021426:EE_|PA2PR04MB10448:EE_
X-MS-PublicTrafficType: Email
client-request-id: ee75d3d6-c219-4b38-b00f-42a9c1e305dd
request-id: 8691e29f-3603-4b0a-3bd3-08df59b283a9
X-MS-Office365-Filtering-Correlation-Id: 8691e29f-3603-4b0a-3bd3-08df59b283a9
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|376014|7416014|4143699003|5023799004|11063799006|6133799003|261022105027099003|261021121427099003|261021123027099003|261022075727099003|261026121527099003|261026140227099003|3023799007|22082099003|18002099003|56012099006|261009223027099003|261009221227099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 JuTYrBgCgmtiuNmhkjY+WktAglNik4tJmTGONtYtlQbbD/GD3UOjY7215rP+Ty0TTkSEcu684qJeCnxHYihwMQPmP/eS3Mp+Jg06FoThfPoNEDF5MFW7MR5xxwZqZuR+A05Fspo4rkrPfa2zTQP5IzyfXiwI1YO6lKgy/EpQqeqFA0RP2dDhNoCaEv1P9AMFAS2Xm4CV9BoYYZ6ow1XySsqm3vkqumslbF+AWg2HeJqQVK1Evrip/GrFUUaoE03P2yCMnzpVJa+KPuRf0KIYIkLylhWA/QVKG7p40ApwJng/lK9/Vz4MuFf54p8drj/FYh+LZgo/b9wjLGLVurBvuLaILkCeUrtP4I0BUHbj6QuI1sm3uf2Z8ECZMPvI0ew4VU21AsAe3Wm9PHceppsg/Q9t4ozBOuptWxN4yw8On9aszDr+C5xsIPWHBHA0E+XAUFRbgFJlulr3BHuChvRuZ64YdhU2bBSBoyhM+LJe0NLMyuTSthZi0doIpnbMvoP4yu5HPiphDYBaK4cwBWnDbvE6Dmehv5eNX7PMI4NMk/zyn2eP4oxbKQHvtc5J2IP4CYfkTVohMavKGo7q2w2YAn3mP0HA+T3AclY7uwccxSw5LRyM0WZ+aW3aZVF7idg7
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(7416014)(4143699003)(5023799004)(11063799006)(6133799003)(261022105027099003)(261021121427099003)(261021123027099003)(261022075727099003)(261026121527099003)(261026140227099003)(3023799007)(22082099003)(18002099003)(56012099006)(261009223027099003)(261009221227099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?MHFMRlZuRVdNRFdyVUswTU9OYU44SWtETjVVdUdweWE3dlRteHk2ZXk1K1F4?=
 =?utf-8?B?SWtMTWcvUThJUnlULzhZVWk5SjN3TXZQazNSdFF2WForV1I5ZDUzSGIyRGxI?=
 =?utf-8?B?UUZ3cVZnOS9oSnJLQU9nSWwrbHlFSUhYdTg4ZG92aXBJRCthays5MzhEc2ZF?=
 =?utf-8?B?azVldHA3WkdnQ3JCMm1iQWVsWHZyeXZ2WjZwc1h4OXNkcmJEeXoxL2pzN0lW?=
 =?utf-8?B?Ym85NGZqdURKWURFMkZOc3V4aVVsNFNJMXhNKzNKNmR0SEhuaGt6R28xc1M5?=
 =?utf-8?B?VTBVWjNReFVRMWplamY0L09vMEMvN2g5Z3JTeE5PZlFyQm94NDV1VXFhSGdv?=
 =?utf-8?B?Q2xjRTN5UU9Cb0V0RkwxdUUrMXp6MFozcXJPaTR6TU41SUVta2V4dWpjTHhQ?=
 =?utf-8?B?NGYyWEMzUnhWNko4dGc5c1FJWGxPM3QxcFl1eXFadHFYTDliU0VRYytQaDBa?=
 =?utf-8?B?aHBaRU0yZWgwWGVlTWdNZ1N3VzVmQjNVV1oyaWpKVkdCOG9FdkJ0b2ZDT1E5?=
 =?utf-8?B?UVJtaXZRUlpHNlZkVDFvMktnSzBBdVpnYmZ1WFpvTktRZjI3amFRbE1aOXFO?=
 =?utf-8?B?YUVRMFVhMmtuTlZaUGlzZTc0djIxMlJDWWs1Z2NRKzV5dEgvNkt3ZGRUTVdO?=
 =?utf-8?B?K1BQU0d6QXR3TW1nam1PL2FmVkd1R040TmFGaUJJdFZTZjUrNDB6djZ2QVBD?=
 =?utf-8?B?bkI3R2o3NVdQb0JpYWk4TkYxREp2cVZHMk1NdDRpWmNFckZGRmltNEVVSG1n?=
 =?utf-8?B?L1Bhc1gxbHBhRFlOajVxTHJPUTFSWVlQVWs3eUI4azR6QUtXcXZNbElDbkFC?=
 =?utf-8?B?cGtlS0Uvb3BDNU90aHpENUV0Rmt5VEE2QzdXMXdPL3BTajVTYjhNajl2aGpL?=
 =?utf-8?B?NjdCUDVJc0dyYXlrQWNGaSs0elJBZm9ldTNkRzQ3REpWalJTc1ZUc1pBNEFj?=
 =?utf-8?B?Z2M4c0prc0h5MHVrdkh3T1ZzdXpIQkdZcTYxVDczanc4K0V5V01PeVZ2VDZq?=
 =?utf-8?B?T1BTYnhCZEp0RWlaTE12TFZnb29oendWUCtZZzZYNk5TREYrNC80eVFzWDNB?=
 =?utf-8?B?SzNNVmFTYXVOMGplOEM5TmpwTTRWVC85NkVsZC9idGhLRTJINGZLRlBXUnZl?=
 =?utf-8?B?bVJOTEthSi9uVlhRcG1tRmh5YVpNQXplWTM1QnJjRzNNaEkzdUd5aXhDOHFw?=
 =?utf-8?B?Y2libE5rc1pIWWVQcWpnMXdrb3k3RXBsaVlaR0huWUNZWjQ2SXQ3eDd0K0lk?=
 =?utf-8?B?dTZWVU5KbkIyZ2ZJUjMybnRGbG5yRjJNYzR0ZC9XUTFKL2hPUEUwR0Y5Nmxz?=
 =?utf-8?B?WEhGcFVzQ1R5cXlQR2dleGcxYmpUb0tFYll5RFl5N3pGeEVvVDhEUlY2bnRs?=
 =?utf-8?B?TjRUOUdUQ3c4THJIS3k5MmdsUGxER1QwaWQwRXFBZnRaay9reE1ZSU5jRGpQ?=
 =?utf-8?B?RU9Yc1NaQUhZNjNPZDc2aVgyR0w3bi9DRThIcUN1dktsWEY2c2NqK2tyREpW?=
 =?utf-8?B?MDZXTjZjc1YzWDZtWTFkTHF5dVgvUlFHR0tkVnNXMng5RnFURDI2VHRyUno1?=
 =?utf-8?B?aGtMWlVPd25MbHNjZ2lHNjdtR2pGczNJRk0xTUk4WUFuY1IyVzU2WnZYK3RR?=
 =?utf-8?B?RFdnY3J1L1AreUM1TE93NUZhY2ZDZWkyNmNWcW90NXExQ1BKT1Z0djhnZE1R?=
 =?utf-8?B?d004cGJJV2Q5ZC9KTVN2bnk3Wkk3Q2xDenVCRUlkMmU4MmdwTVFGNDZ5YTc3?=
 =?utf-8?B?Zk5xOG1KbDRMYTB6YlgxVTczazd2aEJSMlZ3SGE3TXZ5TnV6R2NMWERNaTBo?=
 =?utf-8?B?MVJsR2RWb2ttS1NrdjJ6dVpnbVF4emc4QWJNTThXT0ZCWTRKdDlkcGtlR2lm?=
 =?utf-8?B?NEZFOEt4MkV6S2ozUzloQmVYZEMrdktMN0tMTUFockRnTWV3K0o4SHBVb2dZ?=
 =?utf-8?B?RXJwUHpkOWJYb2NyOTE4T2lGNnQwRVpWMHBwalM4WVF3YmNHbWx6ZTRpUEFu?=
 =?utf-8?B?VElGSUovTjd0RmZBOFFNY2s2aWJ6enJObUgzTlU1UkIrT042SWxMZE01eHE2?=
 =?utf-8?B?YlBuREU1SGdOVXNyN05LSTRhdWFXWVg0UXovb3FGcU9sRTBOakJuUVlud045?=
 =?utf-8?B?ZkZhaFBXdS9STkNjaEhJQ0NVLyswaitYUDFYVGJuam1zRE1xSER0Nm5Vc1Ey?=
 =?utf-8?B?RFBveHlTTFNneitVS3B4eTZDMUZrQWhIdm1yTUJRdHlIQTNITXF1bW82MkdD?=
 =?utf-8?B?SDgvM1B3ME90ekV0WGFRT3RzNU1jMXNUMUwvRThsMDNNQzVweThqODR4R2I0?=
 =?utf-8?B?eS9QaEF2cmd6QTBsQ1Y5cDE5Qm00N0N4ZmwzTWdocEY0QUtWelJzWUhuNzRw?=
 =?utf-8?Q?WDr8TQGTKH2Nmbww=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8691e29f-3603-4b0a-3bd3-08df59b283a9
X-MS-Exchange-CrossTenant-AuthSource: AMBPR04MB021426.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 07:18:55.9113
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tODFNcTvKp/M+AxC62Cl8EnjvqRwFWA6qrrWWwHle/Ngt38+jPGeMxC1d7vB98LxmbhJk0tYNYj1SGUyI9Rh5AZmxWQa3qxGZp5+bEKX/f0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2PR04MB10448

On 12/10/2026 4:40 PM, Brian Masney wrote:
> Hi Ghennadi,
> 
> On Mon, Dec 07, 2026 at 08:26:28AM +0200, Ghennadi Procopciuc wrote:
>> Thank you for taking the time to review the series and for the feedback
>> on its intent.
>>
>> I agree that the SCMI server is supposed to present each agent with a
>> per-agent view: the specification requires that clocks an agent cannot
>> access are not visible to it. Combined with the requirement that clock
>> identifiers are sequential and start from 0, this means the clock IDs
>> seen by an agent depend on how the platform is partitioned; any change
>> in the partitioning renumbers the clocks.
>>
>> On heterogeneous SoCs, a hardware firewall is often used to split the
>> SoC resources into multiple domains, e.g. Linux and real-time. Users are
>> free to decide which peripherals each domain owns, depending on their
>> needs. For example, in one configuration Linux may boot with only the
>> console and storage, while in another it may own the entire platform, or
>> anything in between.
>>
>> On the other hand, the clock IDs are referenced directly in the device
>> tree, which is an ABI. If a strictly per-agent enumeration were used,
>> the IDs would change with every partitioning, and a single upstream
>> device tree could no longer describe the platform consumers would get
>> the wrong clocks or fail to probe, which can leave the system unbootable
>> when critical clocks, such as storage or console clocks, are affected.
>> Building a dedicated firmware and device tree for every possible
>> partitioning is not practical.
>>
>> Given these constraints, the practical choice for such SoCs is a stable,
>> system-wide clock ID space, with access restricted according to the
>> partitioning. This does not have to break the per-agent model: clocks
>> owned by another domain can remain visible as restricted clocks, where
>> the agent can query them but any attempt to change their state, rate or
>> parent is denied, as reported by CLOCK_GET_PERMISSIONS.
> 
> Putting the ID issue aside: The different configurations of the SoC
> resources will need to be described in device tree with a series of
> dts / dtsi / dtso files. You won't have one single DTS file that works
> with all configurations.
> 
> Bringing it back to the ID issue: The issue for SCMI right now is that
> the clock IDs need to start at zero, and be contiguous. How about if in
> the firmware you gave each agent a virtual clock ID that's stored in a
> table and is stable for that configuration, and use that virtual ID to
> map it to the real clock ID in firmware? Then in the relevant DTS files,
> you can just include a header file for the clock IDs that are relevant
> for that particular configuration?
> 
> For example, take a look at arch/arm64/boot/dts/qcom/pm7250b.dtsi: It
> uses PM7250B_SID, however that's not actually defined in the file, and
> is defined in the files that include pm7250b.dtsi.
> 
> - arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts sets it to 4
> - arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts sets it to 8
> - arch/arm64/boot/dts/qcom/qcm6490-idp.dts sets it to 8
> 
> So you could have different .h files with the various clock ID
> configurations to keep a stable name in device tree, and allow the IDs
> to be different.
> 
> Separately on your cover letter you mentioned the clk_disable_unused
> step and I have a patch set to improve that.
> 
> [PATCH v4 0/9] driver: core: add a shared sync_state helper for clocks, interconnects, power domains
> https://lore.kernel.org/linux-clk/20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com/
> 
> Brian

Hi Brian,

If I understand correctly, your proposal is to use symbolic names for
the clock IDs in the common device tree, while defining their actual
values in configuration-specific header files.
For example:

s32n79.dtsi:
	uart0: serial@4a030000 {
		compatible = "arm,pl011", "arm,primecell";
		reg = <0x4a030000 0x1000>;
		clocks = <&clks UART_CLK>, <&clks UART_APB_PCLK>;
		clock-names = "uartclk", "apb_pclk";
		status = "disabled";
	};
	
s32n79rdb-variant1-clocks.h:
	#define UART_CLK        0x9a
	#define UART_APB_PCLK   0x9b
	
s32n79rdb-variant1.dts:
	#include "s32n79rdb-variant1-clocks.h"
	#include "s32n79.dtsi"

	&uart0 {
		status = "okay";
	};
	
The header would define the virtual clock IDs exposed to the Linux agent
for that particular configuration, while firmware would map them to the
actual hardware clocks.

Is my understanding correct?

If so, this means each partitioning configuration would need a matching
device tree and clock ID mapping. It would also mean that the clock IDs
defined in the upstream device tree could no longer be considered
universally valid across different firmware configurations. Instead, the
ABI between Linux and firmware would become configuration-specific,
requiring the DTB and firmware to agree on the virtual clock IDs.

If this is considered an acceptable approach upstream, I'm fine with it.

Thanks,
Ghennadi
