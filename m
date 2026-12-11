Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.70.22
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797007167;
	b=1VvuJtpa6DqXNp9rb2ovpHxH8KKiyCwG6GFpy64nhI9nYFndzzmOGJGqSkRNAakb27bL
	 kjuLJPkeTTvYEMw3oByQ+N7LzmQUlBaWT0NMzXRWSUyB2GxqjPeH7u9vYPpZL/23liN3N
	 wuanU44bYVC+G2zROn5O7yhcB4Iemlkdt/M0fLeY7xuo21NKEUOY1nQWdsYjYoTxZXQXo
	 pifMsPnTuBsr7DIoV/+IEGR7JYbm1GjjJFBjy6gisOm3UjvkRFIAD9fpAQ39GxIruk+zp
	 qTtDLjuaDjYdDy19MM/43ZG2RmmhwBqhwjpMNQas3/tzaejgr3wWI2qYMCBxmBBDSvQ==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007167;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 DKIM-Signature:Authentication-Results-Original:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
	 x-checkrecipientrouted:NoDisclaimer:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=BLY/OiKiyMJWTxelzozdaetIjn+wYqsPircWID/EsCE=;
	b=aA0t9jz5IWFyd/rr+ifKM93Ujg+nEUJFD2nnxW4nXyR5FlptPKVGngYvDdgb+mjldv9V
	 r7LDIlp0dx5dR/V9iLUV0zS55ftBqmZjyJUnAjwgCb2aGSlPhjOw8C+1Q35QK+Dpx6GJ+
	 Ir6x9Ko0MaZ2eyKKs2Gq/nJEtuw4pVfMuTQhi2XWT68djl7zf6lSlltgNoN67GXPkBQ58
	 kuzD75WNa4Zg6iW66z2+/cqOfEiBW23uKupABkCrhoi90X5bn8817zgq/LJzRfVn8Hph5
	 CevRLGmWMy0oarxm551b1hhf1eG85DBVb6n8SHf1x+d20rjqdOO1Iz7x03RRQTRdcNw==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=Ms7zJKqp;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=Ms7zJKqp;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.70.22
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011022.outbound.protection.outlook.com [52.101.70.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B4B0606A31A;
	Fri, 11 Dec 2026 16:39:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B4B0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=Ms7zJKqp;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=Ms7zJKqp
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=V15V44v6GRyz61Bb3zDD/0DqNqcHo4AKvHN2+jb2RZxzLI/zXPDEWMWZMwxmJZUlY6595kSKimuy9xA4RZYFWLeaVJiNwFA9hwa2GX5eMTRTObbN4W6KA4MXQDHekZi8HU70W4jJZbiJfYPKB2THbQGLhU9JwifiFeGZ+AmUIDv32SHza+Nk88vuIVc4T/g4R6Ut6lULe7lOP1yWevz410AIwyDBFdXNKSTk6SpLfLbUd6oE+rO4cEY68QfIIBpjXv7LDCtD95RUkyUyh1WcFZH7bLKMH9GMY/r+Gr7wX6hg3q+Pi9B3LbGQBRkOoV9ZeFSn/AKb79ZToa4sgRIeeg==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BLY/OiKiyMJWTxelzozdaetIjn+wYqsPircWID/EsCE=;
 b=dK37yMZy3QaABlEK6WHWc+4UhBGRWxa02kLXNc6ufNj85KSfbMkek+Paq3sp73rTx6AhULPrbkCq0mJqIfQdKOQR2L6W7KwpgQuT6FnDpO3cS2A+W92Oiu4bAVV1Alu/fBJWa810D9LRln9er1atc5QtBr69Fhzvtl6UqY3C7avq9xKbM9wIYvk9L0foO9BlkC20TLKhuS3ZAswIeQ2DJ2uSl5DtYjwH5ZewmrxBtBSOkFkonpGbx/c7UuBt5IhyR/B+4BsOF8b8aqIeJWnmLcSMMHnP2YT4qpGKyJovMZgKmufIBAlOax4INOEoe+O321wGJDQZEv+615lyzZxRzg==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=oss.qualcomm.com smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BLY/OiKiyMJWTxelzozdaetIjn+wYqsPircWID/EsCE=;
 b=Ms7zJKqpuDbLEBiejW+Z8F5F9QYZAVBSKjGHXLtmzzk/0Kfbqnfu6IeIrgXhc/kCWprKjiCvrOM/yljlnF/l2MpQ3v6ucVZ6Fzd+FJks44MjxcWTdWTKnbQ75/72pJnXOjai9pWnfkyVyxa7fXM8LP9ZjNfVNUJQ2AKYJuu77vY=
Received: from DUZPR01CA0272.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b9::12) by DU2PR08MB10037.eurprd08.prod.outlook.com
 (2603:10a6:10:49a::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 16:39:23 +0000
Received: from DB1PEPF000509FC.eurprd03.prod.outlook.com
 (2603:10a6:10:4b9:cafe::41) by DUZPR01CA0272.outlook.office365.com
 (2603:10a6:10:4b9::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 16:39:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DB1PEPF000509FC.mail.protection.outlook.com (10.167.242.38) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 11 Dec 2026 16:39:22 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FjRXswoHy0pUE7qQYhYTqOGdSYriS+WR733BDaJpMxLfgec/Qj4jC0ZcxYPUkRF3yId2vWec2dgLxEJgr5LfHEuRrbOveMbbEf8+Bfalzqk5Igh1Orge710COU1qvG5z3M7OLbgDIQQLRAN+wAoVguP/pN2G43bVnUtLn6QWMtgOnY1KaU/xYwsWaNYn0eehyTflGxQbRqKDi9H9WNNXtQsBmlLQ8NZrH0ilX+kty3VkTDgLzvUa0CWh1jW1EXlQ3SlO5tDCoQSY/O6yITD+rFqLmpIwqx+Us/zX6yCvK0u/yvpah56u1WMkt2iGGPX8pG5GR1/ZHEPt1Qg+faiqow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BLY/OiKiyMJWTxelzozdaetIjn+wYqsPircWID/EsCE=;
 b=GC2oVMSluVXz1zhK32E1GLFFc8Kj8IEfpT3G+JLSdnH8+elZuaJ1f+JtthWR+XoAILaFSQdffkpyX2h/Pns2bNQHXHPidZ+abBnt94ZczpPI/wvRriVpjZMkqXJFEhWZ4J/pPk2nSnSxLz6xLJxauFy4Y2S6RYCvWcuK+PTOvZEp4w6fzUfRaJWssdqVlByNHO+1iyonbwWxeKf4+5OpBlI2xQBgUz7L9R62qJTOZ5Qcnn9sH0RNqfTv7PgxcPzINwrKnhSrKlOIRBpsXPVe5Ov7PkmOUNH7nWPIgb0NOW0aymKtl7OPPyq/5VnYMNZRbk6pB5Kry531iiE/Zz/+gA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BLY/OiKiyMJWTxelzozdaetIjn+wYqsPircWID/EsCE=;
 b=Ms7zJKqpuDbLEBiejW+Z8F5F9QYZAVBSKjGHXLtmzzk/0Kfbqnfu6IeIrgXhc/kCWprKjiCvrOM/yljlnF/l2MpQ3v6ucVZ6Fzd+FJks44MjxcWTdWTKnbQ75/72pJnXOjai9pWnfkyVyxa7fXM8LP9ZjNfVNUJQ2AKYJuu77vY=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AS2PR08MB9834.eurprd08.prod.outlook.com (2603:10a6:20b:605::19)
 by DU0PR08MB7945.eurprd08.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 16:38:48 +0000
Received: from AS2PR08MB9834.eurprd08.prod.outlook.com
 ([fe80::976a:9727:fb7b:349c]) by AS2PR08MB9834.eurprd08.prod.outlook.com
 ([fe80::976a:9727:fb7b:349c%5]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 16:38:48 +0000
Message-ID: <0e7761af-a96c-4773-b627-498a3c76f721@arm.com>
Date: Fri, 11 Dec 2026 16:38:47 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 4/4] arm_mpam: Add MPAM-Fb over SCMI transport
To: Huang Yiwei <huang.yiwei@oss.qualcomm.com>, sudeep.holla@kernel.org,
 cristian.marussi@arm.com, james.morse@arm.com, ben.horgan@arm.com,
 andre.przywara@arm.com
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 reinette.chatre@intel.com, fenghuay@nvidia.com, arm-scmi@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, trilok.soni@oss.qualcomm.com,
 aiqun.yu@oss.qualcomm.com, yin.li@oss.qualcomm.com
References: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
 <20261210113420.128-5-huang.yiwei@oss.qualcomm.com>
Content-Language: en-US
From: Niyas Sait <niyas.sait@arm.com>
In-Reply-To: <20261210113420.128-5-huang.yiwei@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P302CA0004.GBRP302.PROD.OUTLOOK.COM
 (2603:10a6:600:2c2::9) To AS2PR08MB9834.eurprd08.prod.outlook.com
 (2603:10a6:20b:605::19)
X-Mailing-List: arm-scmi@vger.kernel.org
List-Id: <arm-scmi.vger.kernel.org>
List-Post: <mailto:arm-scmi@vger.kernel.org>
List-Help: <mailto:arm-scmi+help@vger.kernel.org>
List-Subscribe: <mailto:arm-scmi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:arm-scmi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:arm-scmi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic:
	AS2PR08MB9834:EE_|DU0PR08MB7945:EE_|DB1PEPF000509FC:EE_|DU2PR08MB10037:EE_
client-request-id: f71d0c5c-e3f6-4328-b6dd-58a3e232d6d2
request-id: be82bac2-6981-45c2-14f4-08df57a53b3b
X-MS-Office365-Filtering-Correlation-Id: d7090a33-6162-4737-f3a3-08df57a54f73
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|23010399003|376014|7416014|1800799024|22082099003|261022075727099003|261021121427099003|261028144727099003|261009223027099003|261102123227099003|261022105027099003|261026140227099003|10067099003|18002099003|56012099006|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info-Original:
 RmYrBG0FciA1MjiTLbxFKi4MahnO7Zbw1ILXxiD2fkF1jtn6YCa5Pl/4b97iFZ96IFYM4JeWtYgC4WNJjSFZPc+KPp9JvpmktUdcil49lwujU2QDyDhxBYWti1UXSVDF87AJQQZoywsmpbOTvNb3wZCiYgkccP2r0YQS+J1R0F0Hbx7KhzsQejP9fH9ZoX4V+GEJNPcQCMjyDy3AOqc4NYFRWm62G7JTIVXPBDztOIct45Z+Unjkw0yObFlaAD1XoY9cgA3iQpMnqjwY6mLxqH6vwdhuTxuxcPnWwNyR0HYThNcXzte/49KG4wuQtAlTEBoqlY2+0Ax/+gAzjvUiYRo02OD6SUuXFbK/23oWZaqUUPLsEZ7dKFFW2sOGMJaESu4Wy6sdfE76LYdTsMklNbp0xZx3NOrhmyfUxKGFkR7huAanKuuI4Kh8lm05m+SwHSRDdK+8W4HwTq6FI6N3DWSVKAw8hkf6pZ1135sG1kfhm6JYEhYrysqybtFf3huN2xpsyIo0Xe4L87WpIURWPw2RgXu5blHoG7FTkr2nm2eG+HrG0F4+LYD1myfdWPzq3GaZlVG68WRvm4ld97va5hyDKGOBZNd6LPN9ntjAdVHz8mAsstZzfjh91CuTcl4C+Gz6UsCIb/Xrc4bGmMlRzmhnLBx6B0D4vmutW4F9hzQ=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(22082099003)(261022075727099003)(261021121427099003)(261028144727099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026140227099003)(10067099003)(18002099003)(56012099006)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-Exchange-RoutingPolicyChecked:
 NERP4PpBsJVAuNPfSx2XtNGiSaQ0dj0hHTbistqXO62wyFWxnaNS5dluKZWP4S7qOwuZ4Y8sp1cZkq5ZvI1bca7eiOBeFrzSmrSUUJUvVBypwcqlyi8Oa9eUzuGCmrum3h6LUjTduoLQvBUitroDMVvvLjKiuVZUArE1RQ1XHTwJtvSvveV+14HWiGnsWCVtDydFXx+ZgUdh28CiFV1ok8NKsh/sIusNcXy2SWLxAjJmEg6TzIb29e9fEsUz+Om7H2cUVlkccOhVmBJqOMTVAQWsNXCQ6Xj6GhEWyQmodZ4lXU8RDVFSnLvZYUgaMAKEhJaWXwqA78w3dXHkRV6OkQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR08MB7945
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 DB1PEPF000509FC.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	be82bac2-6981-45c2-14f4-08df57a53b3b
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|14060799003|82310400026|7416014|36860700016|1800799024|35042699022|376014|261021121427099003|261022075727099003|261022105027099003|261026140227099003|261009223027099003|56012099006|261028144727099003|261102123227099003|11063799006|4143699003|10067099003|18002099003|22082099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	2BaqYKBHctNVLmNIk2W+DfjbkyFsVleTxi1n3VCUgVkeR7lMZBS0Xz7vzGeRv1xCWpAkXlPVIWWqP4nt4bA0I52xrr1bj4npwKoFeytM2OOviFnpgYqHNFju1JliLXFLkeaoMS+TiYGP6ThIBZuOxp/N74iBdVE83OnJCukc6eJgtM3QMGcANUbyHSedmWrOtUkV7dGJjrbgysfhPPw5ySJ2gqKZqsi5/CKzdjMnW0VsLYINpf3l6yZxJPcPG9EW/IdjO2W00bIjEZwggxotW0AepL+YsBorYmq/lpko2KHiOA32NZCj9wvazLZ5vSBrLL8EPZWThttFwAYApADzBHIZPEYISn+MuDrZ8VeuYyzxGStCfD5hKDwtE8SlfyEh9eqPhvn8F5Wy36x74ljesLe22vUVS/yA0vOwCqKG917kIkSIaqjkMUiOGZEVuLQdOOKhTgfth+MyXXnmEHEkdeUK6PUvQg/hPpUqQhjml3/GmvP3pIWds0Rd+L3NFeYgfO9iUWIwkD6bbAYYX+VezV1t95WV5OuDyVMXiiWhPb7UP8FM8NnZ3m6xfdNrahHwfpR2jRbi53r4fJl1aDDpvqrT8ox+DWELdBgeT8dONUFrswDb5y2es+hOfWl8N29apI40YkSPexHk6vYm70AA0orga51LkGdFBJe6HF+/tUPJtSrjLx69WIil757j+2AEoE75aPm5eDyXxDzpHaS4ZQ==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(14060799003)(82310400026)(7416014)(36860700016)(1800799024)(35042699022)(376014)(261021121427099003)(261022075727099003)(261022105027099003)(261026140227099003)(261009223027099003)(56012099006)(261028144727099003)(261102123227099003)(11063799006)(4143699003)(10067099003)(18002099003)(22082099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	8ZgFeIGNMiymRwKltmykwdsdZkZd9rcbMJAa74dmQCX1HlGEBHCetLo3xqDcjAKMth1XLxUMwNtdM1F5UrY93Jck+J3TJu22TiCYgaTVCd+kgdQ8nYRXQXdhmY0goXOdxajuJfDgKX80zHPY2qLMcuv40S0lL6kifgeXBgIlt0WYAClT2KmYCU6R8jePQRyKGnIMWrJZg1Xa0r3pt9E1ADKP301cKyLg3Q4B0ZjG/oMec+gkIWKuRqT7JUifJKd7kFgLZp3acDFeki/oiSU4e42j3Ot3ck8FKxCpA2Oh9/rbSSSsPJLqJ0wlrKKvpe8w8SLqS9LzTyD4MdtmYg+yq3OSSPh7in+ApF2xJl+FBaMltlaJ75B+cu41owegRrIPFmEv4amUIQL70gHHnfw5oEEml2GHUeoE/nQpWi/GdAvcvGUnQbJcYEOyWreIHAwr
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:39:22.3121
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d7090a33-6162-4737-f3a3-08df57a54f73
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509FC.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR08MB10037

On 10/12/2026 11:34, Huang Yiwei wrote:
> +	} else if (msc->iface == MPAM_IFACE_SCMI) {
> +		struct of_phandle_args fb_args;
> +
> +		err = of_parse_phandle_with_fixed_args(dev->of_node, "arm,mpam-fb",
> +						       1, 0, &fb_args);
> +		if (err) {
> +			dev_err(dev, "Invalid arm,mpam-fb property\n");
> +			return ERR_PTR(err);
> +		}
> +
> +		err = mpam_fb_scmi_connect(msc, fb_args.np);
> +		of_node_put(fb_args.np);
> +		if (err)
> +			return ERR_PTR(dev_err_probe(dev, err,
> +						     "Failed to connect to MPAM-Fb SCMI agent\n"));
> +
> +		msc->fb_id = fb_args.args[0];

Might also be worth validating the MSC ids from DT against the range 
advertised by MPAM-Fb PROTOCOL_ATTRIBUTES.

Some MSCs may also be non-functional, could use one of the MPAM MSC 
commands during probe to check whether the MSC is accessible before 
adding it to the MSC list.

Niyas


