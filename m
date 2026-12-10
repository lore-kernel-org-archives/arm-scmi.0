Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902481;
	b=E3ep+ueSBKBJnoPSs5jF2PtNZCaR9dLHzbzeslH4X7sZyEJTjVsDUCufXUfXu3Pw7Oqo
	 Nchz9+4o+FqUnfdeUByQpp6Sj8fhFZxVYjOX5mH51jDj1QFseoNvD6+WRFg+4PGByGNHB
	 yoR99F9PyMkDBtzVf77gHtoBRomtUcAmc3yGxGQqOa6ySZN+N2L729GFpPL7XG4tHRiUn
	 T73tQoTuUnLk3dsfz3YVaqks6cnknj2bOytiDgMTz6Q9FgcL54vPuvN9Y8mVjeyQnC8nF
	 JRAkwKEqnOwT+RR+loe1GYypT+JIKVSwwclel3+vT3ZEFreKQuFiaayStKwLEjDMI2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902481;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VEO1uPmxqfQx+DMm00odI66O2j+lj7AD7bSec8S91oU=;
	b=Jslzq7NWoV2ZvHPhmuUch3T/7O/8ey74sq2VQXCmCJA7htWP8K4K5UMLaE31/f4NFq+Y
	 jJZgCdXFWMh7TJEgw4rNJDZPgiItbbDz/bkFhIpMHFkutgVjQUezssqam2GBJAd2NoF1y
	 SUnMWKpY2ERO7VPEc+8fhigjBQlEFVk/8nlnhJ/uyu0/bbYqm618tRC1ZYO3mjvHiQq+D
	 WyrVQqhq4+ZYUOdT4FhtDk3zWQGi+510h6sm5GUuFaRJclWPL7ThOSCZauiaOS/0bi6Zn
	 HT8ej3XQjNvTFtC/q3F3cpkSEpoFXbWUKKHkVodl/nMgNEqnNmfaCbHLEF+D33fHmWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PRGPCwWh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AJfhjsaN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 267B8606A32E
	for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 11:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 267B8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PRGPCwWh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AJfhjsaN
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7SGdO3900706
	for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 11:34:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=VEO1uPmxqfQ
	x+DMm00odI66O2j+lj7AD7bSec8S91oU=; b=PRGPCwWhVZ7ah+o0HvhwKtyKXps
	1nGqzlUPNGKAGUbYSI+REgJue3A1V8tYWkwQUmpx3/cYBZwHNPdVxpDEs2+cRdje
	CAiCrm30ctqMP6rDp8RF+sVsoTC7DlcBGS6jz+OaMoYsuUNs+DHUy5OQY6yYx2nP
	mNzJZS2b910V2Er3q/BY8dWcnrQE9VZfmNfe/j5mqTi0G/5wTqd3aw6MTBF+stDF
	/5c71yWYxzB4trerpDn0I33aOPCyITpViHaq7bgtNq0j0gvGjJXZ+OC+/F1YV9pl
	3Qw+1DL+FkgasJi4K5YH+QkQ+5296AiFSfqx3W7ImneQ2asHmqCK4Em9Pbw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjgw7g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 11:34:40 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f398eed127so25772535ad.1
        for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 03:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796902479; x=1797507279; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VEO1uPmxqfQx+DMm00odI66O2j+lj7AD7bSec8S91oU=;
        b=AJfhjsaN7KWbEBSN9Z7cbTJA4SPyNeeICegB5twfthSyQIW9nxhtvJw/bOHI74jbs5
         ugHPju9UYTF2XNsbs2aZldsYP9d/ufAtzSYLxaeIcFSD/bCaDBUxuzVy61md6t3cBeYM
         n+MXynXixC62fvF07V8UGa5GWCtJL8kKJx0Yy+BGSjVcN1RzBZ6tiosfZgSxlOZjLSeb
         CvNbeNTe7+VAcyvdwYL2SBNJ56sY7TW7gJVCb3ZOKWkFxP99bxypqNcCCJ2pag5g3iWu
         8244Utm2418Q6NZJ95aX13o9dyVT9vWamERQ4PWg46w6NJm2iFwiao2CsLe9vM4R3cp2
         93vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902479; x=1797507279;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VEO1uPmxqfQx+DMm00odI66O2j+lj7AD7bSec8S91oU=;
        b=rTB9kv1XUOP7Wvr4AaTvWl8udfsJRH/9dgeUReRZ7Geehc0UfLcBLatuwZJ9v+q5+2
         TtmcmhUpYujA78rn333XR/dNhaGXkr6G0WPMM/WXz36yjdvHJF04KAjJPZOh4Nbt4asq
         fYiS6rc2aNYwjpT/n3htl3yqSbuXdsNHMqOIpSTDMSOl6iOtewbCk0qL5W6zXxwKLMcn
         PEk7BNzxoDkZE2kVr/mn900tciJcfKDV3P0oxw8ZAx5TwoJANKUwZ76TG+fVhCXclMtK
         uslSRczy6JucZRFLB1Vu/ZVa3m6fQftC1QP4pxnVMfB1VfXOCMp8b+0AztE+AvjSV2Lc
         K6Kg==
X-Forwarded-Encrypted: i=1; AL+hErHJjYQDvnV5dscgSNxEVONSNaGyIsi+NQU4hBeo4th0F86jgxW5PxYQ5m30ufytg7i+OiQpLIpI0A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEhgwQLeuNWS2B6AQkujUAvvyDkC5KC/De+moIJROXobvSd7U32
	HJck/RmDyeOrzY4ybLsJman4phb4dOurs43Yo9qu86VJ2ZqUbN98JycMNFq0vrmacqtniBvglSu
	Y3nOLt4uOmi4uSdZk2c5i7qD3O+BE5jP6JYma8Zg9CYDlLv6ak2NZUq5wagVCPQ==
X-Gm-Gg: AZFdTZdMSv7Xxn1DQn6uKKIANBVULn3fQ3/4kRGfk+XePC1Zu0zLUMay8KfGSkwbExr
	XRm+d+wx6jreEuxcAo5Q59acs75IFTlf0xgdTk0qJKU8yl1/rrEP3dnNeevDgxlYwOIt6AB7CjG
	2+KMSaVgLykof2yVq9lk+bocrPXMpQBWseJtZ1YaylTUhVczz1Fo3hPGk5NBpluUMr6Q5qh5d1W
	5IjcMqo5cdbE21FcKeTrBA+XZiwBdsXXSRo5sKzCMjd5SEL1H3I4/eiRQGlZ4bgfBsNBfOS8Toa
	VhQ/2rXYRuu0tFdVAP/F7C6Coq9G36UTmxaUKlbuQ3eapCf0paeXHaerfxcH0+H8B8EjN1VJekW
	Z55OeW9XbETyem6OqAnQVFCqu+4XQa08svMHkZia4tC3Gbna1fUBuPXoAKWCPheKisz3HNSAbgJ
	Ng50tEyQ==
X-Received: by 2002:a17:903:1b6f:b0:2f0:6576:280f with SMTP id d9443c01a7336-2f42c3ebbafmr61969835ad.19.1796902478788;
        Thu, 10 Dec 2026 03:34:38 -0800 (PST)
X-Received: by 2002:a17:903:1b6f:b0:2f0:6576:280f with SMTP id d9443c01a7336-2f42c3ebbafmr61969535ad.19.1796902478299;
        Thu, 10 Dec 2026 03:34:38 -0800 (PST)
Received: from hyiwei.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c4124bdsm38329545ad.73.2026.12.10.03.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:34:38 -0800 (PST)
From: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
To: sudeep.holla@kernel.org, cristian.marussi@arm.com, james.morse@arm.com,
        ben.horgan@arm.com, andre.przywara@arm.com
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        reinette.chatre@intel.com, fenghuay@nvidia.com,
        arm-scmi@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        yin.li@oss.qualcomm.com, Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Subject: [RFC PATCH 2/4] dt-bindings: arm: mpam-msc: Add arm,mpam-fb property
Date: Thu, 10 Dec 2026 19:34:17 +0800
Message-ID: <20261210113420.128-3-huang.yiwei@oss.qualcomm.com>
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
X-Proofpoint-GUID: Bvf4tdpyuEwo9rDkmwT-j_WrrLKZ4HrX
X-Proofpoint-ORIG-GUID: Bvf4tdpyuEwo9rDkmwT-j_WrrLKZ4HrX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX9vBa77CoGBU4
 Hn27R1XcbhK1aK93tjQkaEb/CBGbJi1xRn5bKvER16MB0RdxPp73lKpbl0DO1HKrbsIjCnMuX6E
 uOl10aCWnOsKnp1erBqDP114y7kBNr0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX7epyt1gy9II2
 vf+c7XKK2yAhPTUbHsZn9rFRmPvgwPNGKaUxQ9vvh9CyZHYnKeaL80TjidZoiuspf4h2qBpsFd2
 GsBX7F+dtQ4mypXVT+L0TXjl5xk5OclfSNLaL8wNaT00nmEkw33Vikm6k82SF97ddYdJzQpyDiT
 tE6UAhdH8xNLTMRV0Wa4RgneDiuzRTnSxGzqNHOztYc4JgtMOgCZ0ztXFzP53FhwtB+uuWFBE0a
 F1ZUNpNQF6+J8mQfb4XQQ+7HqjKEtZ0qt+qxThgAzCtu8XsR423ZZ+WklKnYq4KpOuoOuEZj/Zp
 zCbp+wVFBzCgvwdflszoujEWgpFQ9nDSf1e4YjHdIMKlQyS9mnx7obMxGT5muQNenbvulL9TuTC
 NgtNFGNYlyIZY5ltRw0iY3TEhY5YtHtnDr0MpclrgSukMPuIlx6DiLRwxWvT8atkEyZM/Fn+Hlj
 cz6KgL+npxplEyuuhpg==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1a8e50 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=xHqfYA4cmVth5nbKHggA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045

Add the 'arm,mpam-fb' property to describe an MSC whose registers are
accessed through the SCMI MPAM protocol. The property contains a phandle
to the SCMI MPAM protocol node and the MSC identifier used by firmware.

Allow MPAM MSC nodes to use 'arm,mpam-fb' in place of 'reg', and add an
example for a firmware-backed MSC.

Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
---
 .../devicetree/bindings/arm/arm,mpam-msc.yaml | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml b/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml
index b52599b47a1c..78ce166f6692 100644
--- a/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml
+++ b/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml
@@ -27,11 +27,28 @@ properties:
     description: A memory region containing registers as defined in the MPAM
       specification.
 
+  arm,mpam-fb:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    items:
+      - items:
+          - description: phandle to the SCMI MPAM protocol node
+          - description: MSC identifier used by the firmware
+    description:
+      The MSC registers are not memory mapped, but are accessed through
+      firmware using the MPAM Firmware-backed (Fb) profile over SCMI. For more
+      information, see the Arm MPAM-Fb specification (DEN0144).
+
   arm,not-ready-us:
     description: The maximum time in microseconds for monitoring data to be
       accurate after a settings change. For more information, see the
       Not-Ready (NRDY) bit description in the MPAM specification.
 
+oneOf:
+  - required:
+      - reg
+  - required:
+      - arm,mpam-fb
+
 additionalProperties: false
 
 examples:
@@ -59,4 +76,17 @@ examples:
         arm,not-ready-us = <10>;
     };
 
+    L2: cache-controller {
+        compatible = "foo,a-l2-cache", "cache";
+        cache-level = <2>;
+        cache-unified;
+
+        msc {
+            compatible = "arm,mpam-msc";
+            arm,mpam-fb = <&scmi_mpam 0>;
+            arm,not-ready-us = <100>;
+            /* CPU affinity implied by parent cache node  */
+        };
+    };
+
 ...
-- 
2.43.0

