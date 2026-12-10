Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902471;
	b=1C0WiAuzir/rc/ewra2mm31sDQtMFNe6cOJoW125ghbaidKlL7hgtQj/36wIW4DRyXUP
	 E9s1MFO/Vo0ApAh//7SvYY62xUDdzYbuJxquusC0MjHPK7L13JNrKcGXmT/xeKTteOmkH
	 5StuIQ8hnn8QJR20GSxdFjhVVkLxUjOksZjq/y1tV6uid+0wQC8ohS20P/hrJjbSoMyvI
	 1EAPLI48OcmUaMpRL4YbTt4R1mBVQIOOW9j1P0XL6sR214p+e+hc7bE1yHUW55UmjSlyu
	 q8OxBthElLvd61SpLQ/FVst40wwJ2HyaZkqsx3hCJ7rdougw3UtRt236uzuphRyqOog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902471;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pyX2m4PbBcKnMs1NSKPt8iw+QG51NgonAhAvx115dNo=;
	b=2HlFvUcvwUfhqIcuDJnMI7HwyvGKKD2ZIy//mY8NEqLk3cE3igIgMkAlbmSF7Zr7xKvd
	 veQ78H9y9FXYkZB0ht6yGrN+dIFuJizcpsgfAS03Q0hTIIV+6lYnEhGhGRZRhYzwjgxBa
	 HyhjBRY1eEAlUQgN/0rG3A4ZER0hNgbf1RakjAX62HEVgM1oz7zbK77lm1OKzWjEYQvCz
	 uAgQoyU+Z0q5vAuy7xiwpZPmgddjpc097HcBcOSiruimMqqIT4uQrapKWOj5b+RBJsRA+
	 riY0rtRQSIy769gn/cN6FPwrOw1A2K21o2Qz5PBxh2VhpuOtHHZ71muZ3VJmlG5cCHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WygcGSpC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Won6K+17;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF81E606A325
	for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 11:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF81E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WygcGSpC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Won6K+17
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6wpxb3135973
	for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 11:34:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=pyX2m4PbBcKnMs1NSKPt8iw+QG51NgonAhA
	vx115dNo=; b=WygcGSpCfzzOflma+n2jtWTWoF7k3YB9hyjKf+SfQzkDtZQUeMc
	r+qWM03FCyQZ6jSpm85TY112/M3MaQkhpfA8eGf6aThuLgrDoC7De66znNyMqYic
	vyCJhRxX9RKkcDbCkia6sy/avlin5jjhYZ/alwRhj32+NKn1POnIS2XsbS8PavyI
	rtLR1sgmcc7ZNfVORPRvYIpUJVCRHZ46DO3w6u+HxuP0MNH9IJDMGi119nHqeilQ
	lVZA9nwpKxyB1ZY7eqnQUr115eT8gBqVie5bIIrmI9yNiHw0+JaayCjIFvE3iY31
	kNzxNvuE1R+NfsdjSrrZEzVlK79id+i9geA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb523x3h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 11:34:29 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f04004edf1so14834165ad.3
        for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 03:34:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796902468; x=1797507268; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pyX2m4PbBcKnMs1NSKPt8iw+QG51NgonAhAvx115dNo=;
        b=Won6K+17/wYXjp6toinBcI4Q3ztx3Lnp4yAgbFy4Cl03thq1I5q/SiyIbGJDpAjzxf
         J6WZs2La4Ffh+9YJPl4c5i5o4Cskqm9AfZ+rXWRqPL8v6uSjhvAM1o53sq3fgefh1V7o
         k1ZDe09h7qi/KNA84WHo9Dsr/c+qsyiRAVAU88nlOgPgT8Kqxm6bz+oISywoBB+oE19e
         SIB+eae5UEv62Hwb+B40Cumcxjsd7Tt/R5YsJzAC1ZhVE5Q/vz4ZUXLzmKSyxM9bZJgg
         YELN8H3ZvtkUsQCV0DT99gPnp00mJi3+5Gb34u/o86s6CkGrCbtpYydP4H7MKhc4oCPE
         xzwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902468; x=1797507268;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pyX2m4PbBcKnMs1NSKPt8iw+QG51NgonAhAvx115dNo=;
        b=U3e4VwHeXMr/MxZs89X9x0wO8Y1XJ2RrOiZd+oC7B60jmqVo6/mKyBYGZxmMQgYbpv
         LWK8WGPlI29UTFiIpPXjJH6sW/UwgGsJjm4lUXFieRVFTH/6Ja+J3mU3Jw1Tpx98Vzje
         2KZ8a/id8y6kb5YMf/fLBC2icRL9W12dLBgu0ml+pIkJYxgjn8wP5gbyRXiZ/vq2IcTc
         kBafs9DcCRoeqe1HpIyzWWGC10ZE3DeL7Atui2tTK3ikC4lyjGNh0vCBarRej7XkajkJ
         CJJc8X9BFLo4lit4GPy0YZyl2lN52gKY7Wh82aRU1DLUrNfIeymkPWrGGcbgo8PE6Kjx
         xTog==
X-Forwarded-Encrypted: i=1; AL+hErGrXbaAtexMcrEDFsRQi33VsmXVpw6H58/7QmU0uIXsUgCK5uc9/juUyo7R8YdGSdgNVypnSQvFTg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEKzZrlC8tNURp9vRj/jgveZ24C/2AR0lOiZCBA2FlbVri6r1MT
	cZvTMRL83oWwKk0V9yLNJQdxYWhkzUB7MtGlUb0xWKbTn5yxHQJB4SlhotwwZUmPICO/9g1MylB
	v1Fp+9+LKv/UR6xnYWdOEGK+xf2kb2vFnzds5AQqRSshG+otr0r6KYRhaFvaXuw==
X-Gm-Gg: AZFdTZdTmW2tXdrXQakUpgcPPppX9gAbi3RPGLodyr4QudFu4Mi44zBQaB4pulYIpxn
	2WYV3tAbF1w4H/3p1gU/Zu0/xw+108h4wqDL+OzQx+0KS9F77Y3xtlAbETyMOT08KHp8nxg62yh
	89kTI0A89ykm2ROgbyUwCrg/mST1Xpwklpp1I42j7Op82ALwuJjQguiHuQx4eUaLk8VQKm77IAN
	zgryilslZuGqjgrxYwN+7tn5FPj+fSGfhK7hvovgB0rXKH4NN7N4gPDdLSaLOd3ATo4z/rq/pzg
	n/UApNADapjCo1x/d2cKPgHILHooQxIYOaSGFiKwon3hcfPYaNrOGvzP48rEHqpKVbI9+JMQRav
	JbRm1387aW+HVABRXl2E/E2OOiFa7vNDjvJPUJcDCs9QPEUQyy75c6rhj0MjzWBZ9B6gIQfTids
	dTFYVJuA==
X-Received: by 2002:a17:903:40c9:b0:2ee:81:1712 with SMTP id d9443c01a7336-2f42c54580amr48945845ad.58.1796902468419;
        Thu, 10 Dec 2026 03:34:28 -0800 (PST)
X-Received: by 2002:a17:903:40c9:b0:2ee:81:1712 with SMTP id d9443c01a7336-2f42c54580amr48945545ad.58.1796902467912;
        Thu, 10 Dec 2026 03:34:27 -0800 (PST)
Received: from hyiwei.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c4124bdsm38329545ad.73.2026.12.10.03.34.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:34:27 -0800 (PST)
From: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
To: sudeep.holla@kernel.org, cristian.marussi@arm.com, james.morse@arm.com,
        ben.horgan@arm.com, andre.przywara@arm.com
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        reinette.chatre@intel.com, fenghuay@nvidia.com,
        arm-scmi@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        yin.li@oss.qualcomm.com, Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Subject: [RFC PATCH 0/4] arm_mpam: Add MPAM-Fb support over SCMI
Date: Thu, 10 Dec 2026 19:34:15 +0800
Message-ID: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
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
X-Proofpoint-GUID: sCK9x1mjgGgQlYKeoyAcpsrl8glz-twX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX8afcXsfM/zGq
 HSPBFBRdOfNLU5j2iAmKhAKVKRVcbvVEe2EEIzLoCa7bsnWDUNTaSwcV0qZlllAOszt+c3IasyD
 cxyUPdSRKLrDOm2/jckUX1/+WbIG10Sei8WikRyRyMAVCT+VAa7pSyhITqU+FCE2O2R3Z2QFnst
 ui3Zrf2bIR0PataZmnDsZaZKTQK2BN8DALtZ6WfqgddksC0RHwHeYoTJYuPD8lu7/7YwC34Ju4Y
 zwMpofTzo9rvpA3OzQlfOvlIVwnktHGNLbAnJzysZD6pPEO0RKl9KNsA4ZthuRt35zdxVTY6vBC
 Be0a5wUYIGDEiGZoSRiPGuuOZamCzHiwJJ757DGUq7Iy6E0nTIa2mls/1t0nG6dT0n5YGdNVD37
 EOIadoXdfcT9R2Dh33Wno7g8Kjp1oT7/jvwYA+vd5PNrvYXJO3n1GmKNjDN/xGg8RLhD1sfOtF/
 84E0LCdlnHxhL7MFfsA==
X-Proofpoint-ORIG-GUID: sCK9x1mjgGgQlYKeoyAcpsrl8glz-twX
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1a8e45 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=8rNOQlbNFFdjXNNfj68A:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfXyXMAu5j0+RRV
 6x9W1M1i4I426Avi+IaFx49Hhmg6wmiOAKctFOi+FywguWZTmt+5fJi+4jwSf3/Bpcp0xXvYyi8
 uOHGF7tE79H3E66OVHwQn37UmfLcaYo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1011 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100045

The Arm MPAM Firmware-backed (Fb) profile (DEN0144) lets the OS access
the registers of MPAM Memory System Components (MSCs) through firmware.

The MPAM driver already supports MPAM-Fb MSCs described by ACPI, using
a PCC channel as the transport. On DeviceTree systems the firmware
implements the profile as SCMI protocol 0x1a instead. This series adds
support for that transport:

 - Patches 1-2 describe the SCMI MPAM protocol node, and add an
   'arm,mpam-fb' property to the MSC binding, referencing that node and
   giving the MSC identifier used by the firmware. An MSC is described
   by either 'reg' or 'arm,mpam-fb'.

 - Patch 3 adds the SCMI MPAM protocol, with the MPAM_MSC_READ and
   MPAM_MSC_WRITE commands.

 - Patch 4 adds an SCMI driver for the protocol to the MPAM driver, and
   routes the register accesses of MSCs with an 'arm,mpam-fb' property
   through it. The PCC path is unchanged.

Patches 2 and 4 are based on the MPAM DeviceTree support series, which is
not merged yet, so this is sent as an RFC:

  https://lore.kernel.org/all/20261109-mpam-resctrl-dt-knp-support-v5-0-150335a79381@oss.qualcomm.com

Patches 1 and 3 do not depend on it. The series is based on v7.4-rc6.

Huang Yiwei (3):
  dt-bindings: firmware: arm,scmi: Add MPAM protocol
  dt-bindings: arm: mpam-msc: Add arm,mpam-fb property
  arm_mpam: Add MPAM-Fb over SCMI transport

James Morse (1):
  firmware: arm_scmi: Add SCMI protocol support for MPAM-Fb

 .../devicetree/bindings/arm/arm,mpam-msc.yaml |  30 ++++
 .../bindings/firmware/arm,scmi.yaml           |  12 ++
 drivers/firmware/arm_scmi/Makefile            |   2 +-
 drivers/firmware/arm_scmi/driver.c            |   2 +
 drivers/firmware/arm_scmi/mpam.c              | 157 ++++++++++++++++++
 drivers/firmware/arm_scmi/protocols.h         |   1 +
 drivers/resctrl/mpam_devices.c                |  39 ++++-
 drivers/resctrl/mpam_fb.c                     | 145 +++++++++++++++-
 drivers/resctrl/mpam_internal.h               |  23 +++
 include/linux/arm_mpam.h                      |   1 +
 include/linux/scmi_protocol.h                 |  16 ++
 11 files changed, 413 insertions(+), 15 deletions(-)
 create mode 100644 drivers/firmware/arm_scmi/mpam.c


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
prerequisite-patch-id: dea7c3ecb6d7a73f606d340e5f9bbaf45bfb9351
prerequisite-patch-id: a1a862d0dba54bfee9960ee48525f09a1e0df036
prerequisite-patch-id: 648c6fa3bc170270daeb71d793ce761ea2645c33
prerequisite-patch-id: 0851f9cf75c8f7c84bc8150105bc885b46d8a8cb
prerequisite-patch-id: c530298351990d54fba91f4a9ae82f998b2a1754
prerequisite-patch-id: 5a7e0ca6c37c76920991e96d56cf71dba57c9765
prerequisite-patch-id: be39bbbdd2063621cb0fb2d8fda832974617394d
-- 
2.43.0

