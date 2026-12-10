Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902476;
	b=K8uxJGasz4qEkVrdCUWfjR9DvC79uqP2/2TFBaHVhkVsNgcfjtzkxdLKZNWVFLR5OCyD
	 IqKpQvJRQguWW237bgJ2FGKxKCLVuhTpUgICn98tXLsPCItUzg1x+rHjT0peBuYAky9pS
	 VVAoYBNCgCleyLx9FDAzSiN4TmR6B5sjN721wPSed+dFF+6Pvd+gUuLvKDPlEmMYs7WG1
	 Arcg+U7djfrS73tAInwh8+MYMyQ/avrQLT0nuA4EYkfn2lcTagL/SX46iqZiSr2nUAd+/
	 /3bNjnj69f+BqVyEQ4NZrzNPhhUeHxlY/Rnxf9/1MGVCIrfohmk0B3YdPFn385lozvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902476;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5PB2a7reMLaxMtEqA4kPQSf2e+QABWPkjV8NbyoDf4c=;
	b=j4eesBb9kNw+KWvgxEWrQ3qdGm418ILvAOojzJegkvz3ajUp79Td5fMKpbEOUrjoSjlh
	 oDFXxBXC8dnAw1xEr+RrJaT8uavBJYa/YxmunOsTqxjHyqHuE534if3rQuwoS52awyhQr
	 S7MU0uKoZ3sdnwtudziUuDX04mPH0afKF6cR3qqJBkPYFudSeN/19qsRGi7ZVZUnphT7g
	 ak4JNhMzJXqROtDqesyyt1n2OdJOS2pthYDQBhmKPIogQh3YvFqRAkyoFAH2GsZGeN/ST
	 2Fh8317AXF2TT2srbTpunmHT9Oz3VPZi2XUPVLXwljKyBehl9ikWxVUpUkymswR0jZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pq757h0Z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nwe2n6dx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49DF9606A31A
	for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 11:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49DF9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pq757h0Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nwe2n6dx
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7qKxa513613
	for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 11:34:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=5PB2a7reMLa
	xMtEqA4kPQSf2e+QABWPkjV8NbyoDf4c=; b=pq757h0ZYM6Q+1ek2QCo0W0mCtb
	XJ3ba0RCadMrrmMakO6id0yUWTHcpZ31tjas77G65S/Kqadjbm5kAbbqdi3x7wAN
	1qEWpoELq3STJctxGsBkNYRSsZ80yMw81I+BR5QkKrFUn20vr8tSHKoZh/Dy9qxy
	OoKlKugkO3AT4FW1+uiTGMVHhiGH0/yslSzGNI6D6LjL8uJwpJfESKLtuVXMMoSM
	ZGdynQP2Yb9lNbpv6hwlqf9YHz726OjgwSZOucIWJSReMm123DJ6LLeOfjSmTVpV
	FnIY8C4JNWuOM0ngoSMYx1eKtMSlGMzFqFxf8hyTBEpt8/osltawJihatYQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k3hrh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 11:34:35 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0578f1d51so27186985ad.3
        for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 03:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796902474; x=1797507274; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5PB2a7reMLaxMtEqA4kPQSf2e+QABWPkjV8NbyoDf4c=;
        b=Nwe2n6dx6+20T9KiJ4AfJUYq2xDU+2zitZVcDENsmE5ZRNSRYQicaT1luSamA5yqf8
         up8JAt0bu4eS5BmLX+6uKNDygkmgn/RbIZ6zz27FkiPWi+XsMj7R66ybAcoYTUXQiKb5
         i1yuMbwGmsjhFF923mNTZ+g1eb9fHOwyBWETTViSTBebGrGadGgDQkFquTlh+E7cMBkO
         sDnTQmQ28PHAv8zgr+dLs73YkUMQaQEQmoW/eLJq2UKnMih/BtS843UcDhB/v+XVdRlV
         Mh99RjvV+eCLNGMesiGXCZ+zSAAb/bPe3nIBIww3jcSlcefdFrJqR+NYJKPTCs6KzlcV
         4pvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902474; x=1797507274;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5PB2a7reMLaxMtEqA4kPQSf2e+QABWPkjV8NbyoDf4c=;
        b=W10CcITIa3/fIiYSNYXnrdPny4gPSNIM9WbzY9fIQMgp1yEph/ppVNCp76NUhJtgfa
         6IRrcUnxW4dwQBFaEtYaEA/rWoTMcN1Ti45Jw5WkxZkldXsOYnTr6NQtoVZsaEFT57EH
         746tSN1f2+N0lSfZpC36lhn8TBlcSaIw4Mo7c9tmstd5oO7qpBuN7GDgvzKPN3oADzfN
         5E6Dj7ZRvdcWpI+5tZ5WP/00FujjqSyH/tgkxYxSphrlYMrzaHcx6cl7++o+cBX0kT+o
         ptWIrj/5xXEphkmqPwrTGO12Y8UL3CterO6gNZ2CJXDdZbCUCS09HrqILRNCp/WplIqM
         Xeyw==
X-Forwarded-Encrypted: i=1; AL+hErGA7GINSx1Yd+5HZhQ2aYr8HA5pa0HtUpq/KCa/q2zNo+MBGHa1Fplzk7+KOax/9M50u2sIwBN6lQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHHWERVK2TtA1JZQrIAdi2wtYANPOeDGc1XIsZRiYyN+OZ5Wira
	doMKTu9mq82x7HIQkXPenJYjazRC/SheDegei9dFn1mbVOHJoX0I8Rp/OnEXk/I2X4eXG9dpTyN
	mFFQNk4Qtdq614Grs1lpQv8lZ6iER6dw479Ya36boz7bChjLfsebUCXt1SrKtAA==
X-Gm-Gg: AZFdTZdRF53kD+3GbZIkRQ1qedivhJbXRPO3MJ85wtryi4LNsN3O3ck+sB6Pxws0tse
	cksHKjzLb2wlYVXvIx8kCXbsx4Q9QR+Vs6yKiaODeIUxtOxR61tQqIDpHr1aTCq3xcE5gDFQY7k
	3W/VG0uBwnfhhPU3mWtmRY23Lhp2R6nVuKOBpniiXpr0/OmUlInokhZT5Wyy+YtKaJyQBZBfkcn
	2hxrJ4J5OnW+sllgLGW05RuvETAHBHSq0k79RNDURG8XN7VLaX9BhZf+NAf8MyjyxRYDetDzf2i
	+9Ad/4eYGNxcjwmT6gz0sF0pRd/hxWihwuXltMwHzwjgqjBaTWKdo6jErc3ePfK4ih8tVij2E7o
	exsvXVYrAhN9LCpIHHWQGjNN5baw9q3w81p1KsrbOHCsYOvM49wBqTeYihuwNRR3coHuD+zjMsk
	SOY3xWog==
X-Received: by 2002:a17:902:c404:b0:2e9:66f6:7894 with SMTP id d9443c01a7336-2f42c427c46mr58543785ad.40.1796902473605;
        Thu, 10 Dec 2026 03:34:33 -0800 (PST)
X-Received: by 2002:a17:902:c404:b0:2e9:66f6:7894 with SMTP id d9443c01a7336-2f42c427c46mr58543495ad.40.1796902473095;
        Thu, 10 Dec 2026 03:34:33 -0800 (PST)
Received: from hyiwei.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c4124bdsm38329545ad.73.2026.12.10.03.34.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:34:32 -0800 (PST)
From: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
To: sudeep.holla@kernel.org, cristian.marussi@arm.com, james.morse@arm.com,
        ben.horgan@arm.com, andre.przywara@arm.com
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        reinette.chatre@intel.com, fenghuay@nvidia.com,
        arm-scmi@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        yin.li@oss.qualcomm.com, Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Subject: [RFC PATCH 1/4] dt-bindings: firmware: arm,scmi: Add MPAM protocol
Date: Thu, 10 Dec 2026 19:34:16 +0800
Message-ID: <20261210113420.128-2-huang.yiwei@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
References: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
X-Mailing-List: arm-scmi@vger.kernel.org
List-Id: <arm-scmi.vger.kernel.org>
List-Post: <mailto:arm-scmi@vger.kernel.org>
List-Help: <mailto:arm-scmi+help@vger.kernel.org>
List-Subscribe: <mailto:arm-scmi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:arm-scmi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:arm-scmi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: dSbe-5sWcIu5XUq3LpxH7Bq2Vrz5THim
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfXwx0X/AhT57ag
 TtfC26OlX4tDeBqOD2Xx7FPHvqemTnmi/EZdkFZPsyWZBErMAVO94OkVVGEqoSyiyXIv5+PXHNX
 xz5H0jjpia+qRhNFBByPMlzsV+4+iNo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX+y3jXAZzz2l6
 biWSqIOtGWOvQhcWILE617HvekQKWMd/Yt9Ckb/hHJrxjHvl6jy9ySWLmA5Jcq8WTqsUybANqFs
 iDzjpHxogJ6XKZULv8wsgjyUJmVwP1mKDB9SE99xb+u9/x04f0NyxX9r+ett/D1gmIUvSveJ+7I
 c6Dbzc7ppEb0N6QTwxLiBwpEUT8C8Dgqo5mskjaV/2cQ2SNAnzQLFwOwdDn/2M9+KVbeNec2+Rs
 BM8sEDcYvZFWU/tPrRqEejBZN7LZ4nf0WbqGxZOVqCR0phTl+1tYhcuxl10km5dzHkbSgVswSoL
 IRAp5qW/DTPuwXO0b3L58egugnkBXFnb7bXqKqyDnjulUBj8/u3kAz9jTEMhjtM8TZTL1Fr/SZA
 Syxc4cGS4VD43OkOupUKuAy3h7xgrJLTjrohvmGPBEjRNHRRUBX5cjwT7s9YD11qBDrNiDaj1YI
 crFOdjUzgqWKWL1/ypg==
X-Proofpoint-ORIG-GUID: dSbe-5sWcIu5XUq3LpxH7Bq2Vrz5THim
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1a8e4b cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=4hTmCEPo4DQlP6uOs5QA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1011 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045

The Arm MPAM Firmware-backed (Fb) profile (DEN0144) defines SCMI protocol
0x1a, which lets the OS access the registers of MPAM Memory System
Components (MSC) through firmware, for MSCs that are not directly
accessible from the OS.

Describe the protocol@1a node, so that MSCs can reference the SCMI
instance that implements the protocol.

Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
---
 .../devicetree/bindings/firmware/arm,scmi.yaml       | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/Documentation/devicetree/bindings/firmware/arm,scmi.yaml b/Documentation/devicetree/bindings/firmware/arm,scmi.yaml
index 6fc44105f1c3..098ae3f74d3d 100644
--- a/Documentation/devicetree/bindings/firmware/arm,scmi.yaml
+++ b/Documentation/devicetree/bindings/firmware/arm,scmi.yaml
@@ -324,6 +324,18 @@ properties:
     required:
       - reg
 
+  protocol@1a:
+    $ref: '#/$defs/protocol-node'
+    unevaluatedProperties: false
+    description:
+      MPAM Firmware-backed (MPAM-Fb) protocol, used to access the registers
+      of MPAM MSCs that are not memory mapped. The MSCs reference this node
+      with their 'arm,mpam-fb' property.
+
+    properties:
+      reg:
+        const: 0x1a
+
 unevaluatedProperties: false
 
 $defs:
-- 
2.43.0

