Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902494;
	b=CNiGFN86GYEqvwIvaEimQigXYVn9YE0EgEtWw8Ix0RPxdfWPqcBS6jUuai2eyPqU2AYq
	 vA6U43/gfJNVcIuWEhCCjou8At8+FFu8s485w3QzFEqHRA9sPeow4GiZkrlhXsYIkKS1t
	 jkkijtTo8kQU9vOElzMjD632xa7moHphqkP3jW2DBzFNN6/tpc1lTLFwe8HTFSLS5Y77W
	 ELoXMyTGDRxtbhWXiAK0fiuFPk8h43v0j8baxA7oNEaW/n0bt8cMT5Q43zMOLsd/qG9NA
	 SMibapEtxUHzHQ3b62UBd9jYUuCtNxcy9jHqNHX8WJBoaakY45t7PeOclQaZt4tqmGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902494;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ROmJkiwAICt5UVhNGr45+jmC1/aFibE0CzHQj7gFSO0=;
	b=m+doXqEXHmyb2rGGsgcycPwo0dY9oeZ3YgUZIpc6BBSGzr6qPgyWCqL5sK2F+o12Osfd
	 v2JmAUuAk8sPCD3xI1+PnlFtmHg4RSve1UyysQIf9zUE7Sh53GRubMcJYwrk8MERqHyis
	 UGx3ryCpNa3JPLJBdcCbpcy8dVjpz0NJCmKqpDCFbMVL9s7YpIvAEYpYp0wIsHz6PRqwF
	 1yhuPnl4eWS+saA0w8NHwe6DXXv22LKBMCBY/ZoCVW13EBQKomSvDwPmvEFHCx4wscX4h
	 D5vSHHNSuqbXlXRJzAfryatyce8of4cQ9OmVKYTSceKTvVJSmd3YYpYZPOJXdnmOu8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VtuEa2hJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eLOjG7DQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD94A606A329
	for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 11:34:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD94A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VtuEa2hJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eLOjG7DQ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA9dFA53562440
	for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 11:34:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ROmJkiwAICt
	5UVhNGr45+jmC1/aFibE0CzHQj7gFSO0=; b=VtuEa2hJJ4aYxWING7zkrYAYcDG
	haw5ECTOhFYtqrR3bu7EJQzHaU6BZG9LPvb2S5YxElo2Z82w2vOVI5yPi14GkUn6
	P7AvR7rpKV7q87F2Ks1uo/b6q5Y3vmaLSnEKFt5UISQGVdGp81hZbbZP72bcfw1m
	xnBf6IvBXkUz2yV4k2R1k5CnJxh84k+uVmc795p4PDS9ysqa6rPVBJrnL9MXSmoi
	Do+D8LdxWPP+gerJCQf0erurOMBCkacP1NRiL4/t+eWQVxu6asI9SbR0tHgrkY8h
	eIHbeZsvjIJ6h5y8OFsdhpIOC2wDTegEkjwKU4yFZDYAzhXBeI/eVLUh2cQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfdbpu4rv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 11:34:52 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f04004edf1so14835225ad.3
        for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 03:34:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796902492; x=1797507292; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ROmJkiwAICt5UVhNGr45+jmC1/aFibE0CzHQj7gFSO0=;
        b=eLOjG7DQ16y9awTuNmZFcSoVztgeFdw6tJ0FZKAGM/uNWaALZpXR6hR7RYlUIz84q8
         o8CYSEbFu6dlxj/CUjcEzXWFqW8hcgtZ73Hnz78uAjDH7flLMIlSwcy8MjRpqb26NQJ1
         DB4uwKMEL3vTfKSvaoKa/s69Cb9FoTwxbiX1PpwQJls8UW6f346LwEbBWPUl6nXpi2XY
         0MuQaek/bJk5u8jPr5XHEsQS6DXbwzp5g5Lgv+AEjrkKkbY/H1ACXNronD5UbR9NdUZg
         hAKcE3debZbrMNjEpz15Mf6Ds99i/N/J3ZpCc9tSWFimGGWT6Jlt4BnuY4kU8HZfRq5z
         nj2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902492; x=1797507292;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ROmJkiwAICt5UVhNGr45+jmC1/aFibE0CzHQj7gFSO0=;
        b=IWp/1JgJRrHZMYuiUSuXattJsJ9Y6mZD+vI1lmVMjko2iXH05kdiCOA6OD+Es4L1jC
         wMnEFUOcv6OhaoNbyNgxklmpgCM6shtAYLUUVGtbZIod4MoT0vPrD01Rd59UaCOZkAjn
         516JBy7a/+tmfvddEqPn4z1LGFmW5DXad0EtYI8Nukm3ylVJzdipmB4KdIV5zoGPOv9m
         K7XWZ6iaGO/qWvaCRcKe8YbewBrBZG5wseakd0fs2CoBbmsR75V7VTD6jo81wOzW7uG+
         v38l46Gx5P2aF13PQjvMGBf0NXm+CfbaevWXJUvSvbJR972CXB58Ijf1u7RWwr4D/EyA
         Vdtw==
X-Forwarded-Encrypted: i=1; AL+hErEhrzAeQiZYRHQBYEMyoKnoyDiaq9fLCC/Pb82dWpOOUf/obLWydLQXEbAsOQFloohiL4MEm+2NOA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEgaYMz/DZKW47mDIjPXGCfqqkYqXUTsq5b5vklY4dkZ0xVBCcx
	kwaIYrbmCMog6XJjWZg7T2id+jrqbVIguSh754D/a5pZhVl7URomurYjihrnkFuC60RrQZj+g39
	xBYV6lK0SPRtECFyJbVPaB9eB/UYAgxSkwAj1xcM0uvcyKMSBfd7QRa1+igxZFw==
X-Gm-Gg: AZFdTZe32e3jhbek9t5f5wfS/3iOOwkPGttAXZFKgemAeOL9GfpcWA8QnnTjbd1p5kR
	+75f7Xp4rcYDs54f/km4mPRk5ceoZc5tI6Ka4jqkoic7XMJHAllw2V1sVU33QKbKwthkPsJ+N3P
	ObFuuao/R10bfWsP3PYUv6a/b5IDp3cmUdPtodiTRRWtWnjz0l9ffovFFi1By4SKHi4yXDzoG6f
	wVeG8Cs3DPcWi8/xrV+ipdumpcum7Ls9EBrDC4aCrEB8JpNAoKe+tRNfqyRIft+WQxCMRle4C4y
	er12tK8cFXFT7XlMt0TEQwLap6KV/RnR8Lo1Kt5720BcF5CqWHroO1HiCBYkPohaTb8FYjxKX5Q
	0WYOoiscwaZEzH+xMFXauXKD85jfFFXJE0SbgagqWmzf65HbNXapQkSEc2SGribpuVEClX5mw9L
	1SWW0emw==
X-Received: by 2002:a17:903:24c:b0:2ed:a66:cc7c with SMTP id d9443c01a7336-2f42c4354a6mr56113165ad.40.1796902492196;
        Thu, 10 Dec 2026 03:34:52 -0800 (PST)
X-Received: by 2002:a17:903:24c:b0:2ed:a66:cc7c with SMTP id d9443c01a7336-2f42c4354a6mr56110145ad.40.1796902483986;
        Thu, 10 Dec 2026 03:34:43 -0800 (PST)
Received: from hyiwei.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c4124bdsm38329545ad.73.2026.12.10.03.34.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:34:43 -0800 (PST)
From: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
To: sudeep.holla@kernel.org, cristian.marussi@arm.com, james.morse@arm.com,
        ben.horgan@arm.com, andre.przywara@arm.com
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        reinette.chatre@intel.com, fenghuay@nvidia.com,
        arm-scmi@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        yin.li@oss.qualcomm.com, Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Subject: [RFC PATCH 3/4] firmware: arm_scmi: Add SCMI protocol support for MPAM-Fb
Date: Thu, 10 Dec 2026 19:34:18 +0800
Message-ID: <20261210113420.128-4-huang.yiwei@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX4ivwm6L6TZ+I
 +Htw86cuN7tCH0t8KJaBH3QoYSBiXjKs8bSbupYO8xK8tRUayvHop9MX0hxBAcYCAlqXLhydc+h
 6mrbrA0mufYVh/nfo3HSNd9gKmJUQiw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX/TTOO9MDjHHZ
 YZe7ENbga7GkccZZ2fzUZsIgGPlnYjvaT7IDfn5RafD1iZ7u3rnB5rTlzq0f2N8f7Y+lkH+vBYT
 ridNxzbUHu++Dp3UMetZNu6bcQ3f/QaAlP7D71hLvuBouqVB5/KGCz1Eo9ZVwoHxf+xTq30QKx6
 46uXy5b3DCqvaCbBLAvzSqdQ6K55Chy1XS4LLF+ErFcJmT443V/cLS5HMZl2haVXOAsdbapFlrI
 f/MXk5++ooxV17FAbFMhsgnTAJSDYt7J9ndBDnbIRayX9iWmB17eanmRgGRKgew0DvHlSovdIpk
 9rC2FP7O+2xpCS//jWfZQOIDxtjLgZ4CSZe/c0yGDuv7b54hrU8Z43sdAcEPqSL7n+TiueqgaU2
 RYecrMG1YrCh3EXiG4l9jiU68a2O76+mo+LnlfIMKyh5WvJdYoaZse1Er4yN7Pf0M2Fw+e8FJGA
 NR1c/auRDRXF4lT2opw==
X-Proofpoint-ORIG-GUID: 8Ue8vqzqKnUmzJwgcIwzpFBHwLE-_XLB
X-Authority-Analysis: v=2.4 cv=ZYKIpcVA c=1 sm=1 tr=0 ts=6b1a8e5d cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=7CQSdrXTAAAA:8
 a=EUspDBNiAAAA:8 a=mDgyuMNKrUwgEm03uIUA:9 a=uG9DUKGECoFWVXl0Dc02:22
 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: 8Ue8vqzqKnUmzJwgcIwzpFBHwLE-_XLB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0
 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045

From: James Morse <james.morse@arm.com>

The Arm MPAM Firmware-backed (Fb) Profile describes an SCMI based
protocol to access "Memory System Components" (MSCs) in a "Memory System
Resource Partitioning And Monitoring" (MPAM) enabled system.

Add SCMI protocol support for MPAM-Fb MSCs. Implement the
MPAM_MSC_READ and MPAM_MSC_WRITE commands used by the MPAM driver to
access MSC registers through the SCMI channel. Only version 1.x of the
protocol is supported, as the message layout is only defined for that
version. The version advertised by the platform is checked, as the core
falls back to the version supported by the driver when it can't
negotiate a version with a platform advertising a newer one.

Signed-off-by: Andre Przywara <andre.przywara@arm.com>
Signed-off-by: James Morse <james.morse@arm.com>
Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
---
Huang Yiwei: reworked to provide typed msc_read() and msc_write()
operations that build the MPAM-Fb payload in the protocol, instead of a
generic message transfer operation.

 drivers/firmware/arm_scmi/Makefile    |   2 +-
 drivers/firmware/arm_scmi/driver.c    |   2 +
 drivers/firmware/arm_scmi/mpam.c      | 157 ++++++++++++++++++++++++++
 drivers/firmware/arm_scmi/protocols.h |   1 +
 include/linux/scmi_protocol.h         |  16 +++
 5 files changed, 177 insertions(+), 1 deletion(-)
 create mode 100644 drivers/firmware/arm_scmi/mpam.c

diff --git a/drivers/firmware/arm_scmi/Makefile b/drivers/firmware/arm_scmi/Makefile
index 780cd62b2f78..caa61f16d12f 100644
--- a/drivers/firmware/arm_scmi/Makefile
+++ b/drivers/firmware/arm_scmi/Makefile
@@ -8,7 +8,7 @@ scmi-driver-$(CONFIG_ARM_SCMI_RAW_MODE_SUPPORT) += raw_mode.o
 scmi-transport-$(CONFIG_ARM_SCMI_HAVE_SHMEM) = shmem.o
 scmi-transport-$(CONFIG_ARM_SCMI_HAVE_MSG) += msg.o
 scmi-protocols-y := base.o clock.o perf.o power.o reset.o sensors.o system.o voltage.o powercap.o
-scmi-protocols-y += pinctrl.o
+scmi-protocols-y += pinctrl.o mpam.o
 scmi-module-objs := $(scmi-driver-y) $(scmi-protocols-y) $(scmi-transport-y)
 
 obj-$(CONFIG_ARM_SCMI_PROTOCOL) += transports/
diff --git a/drivers/firmware/arm_scmi/driver.c b/drivers/firmware/arm_scmi/driver.c
index b753a02f1358..490f68926ae3 100644
--- a/drivers/firmware/arm_scmi/driver.c
+++ b/drivers/firmware/arm_scmi/driver.c
@@ -3629,6 +3629,7 @@ static int __init scmi_driver_init(void)
 	scmi_system_register();
 	scmi_powercap_register();
 	scmi_pinctrl_register();
+	scmi_mpam_register();
 
 	return platform_driver_register(&scmi_driver);
 }
@@ -3647,6 +3648,7 @@ static void __exit scmi_driver_exit(void)
 	scmi_system_unregister();
 	scmi_powercap_unregister();
 	scmi_pinctrl_unregister();
+	scmi_mpam_unregister();
 
 	platform_driver_unregister(&scmi_driver);
 
diff --git a/drivers/firmware/arm_scmi/mpam.c b/drivers/firmware/arm_scmi/mpam.c
new file mode 100644
index 000000000000..16e357478ad5
--- /dev/null
+++ b/drivers/firmware/arm_scmi/mpam.c
@@ -0,0 +1,157 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * System Control and Management Interface (SCMI) MPAM Protocol
+ *
+ * Copyright (C) 2024 ARM Ltd.
+ */
+
+#include <linux/module.h>
+#include <linux/scmi_protocol.h>
+#include <linux/types.h>
+#include <linux/unaligned.h>
+
+#include "protocols.h"
+
+#define SCMI_PROTOCOL_SUPPORTED_VERSION		0x10000
+
+enum scmi_mpam_protocol_cmd {
+	MPAM_MSC_READ = 0x4,
+	MPAM_MSC_WRITE = 0x5,
+};
+
+struct scmi_msg_mpam_msc_read {
+	__le32 msc_id;
+	__le32 flags;
+	__le32 reg;
+};
+
+struct scmi_msg_mpam_msc_write {
+	__le32 msc_id;
+	__le32 flags;
+	__le32 reg;
+	__le32 value;
+};
+
+static int scmi_mpam_msc_read(const struct scmi_protocol_handle *ph,
+			      u32 msc_id, u32 reg, u32 *value)
+{
+	struct scmi_msg_mpam_msc_read *msg;
+	struct scmi_xfer *t;
+	int ret;
+
+	ret = ph->xops->xfer_get_init(ph, MPAM_MSC_READ, sizeof(*msg),
+				      sizeof(__le32), &t);
+	if (ret)
+		return ret;
+
+	msg = t->tx.buf;
+	*msg = (struct scmi_msg_mpam_msc_read) {
+		.msc_id = cpu_to_le32(msc_id),
+		.flags = 0,
+		.reg = cpu_to_le32(reg),
+	};
+
+	ret = ph->xops->do_xfer(ph, t);
+	if (ret)
+		goto put_xfer;
+
+	if (t->rx.len < sizeof(__le32)) {
+		ret = -EPROTO;
+		goto put_xfer;
+	}
+
+	*value = get_unaligned_le32(t->rx.buf);
+
+put_xfer:
+	ph->xops->xfer_put(ph, t);
+
+	return ret;
+}
+
+static int scmi_mpam_msc_write(const struct scmi_protocol_handle *ph,
+			       u32 msc_id, u32 reg, u32 value)
+{
+	struct scmi_msg_mpam_msc_write *msg;
+	struct scmi_xfer *t;
+	int ret;
+
+	ret = ph->xops->xfer_get_init(ph, MPAM_MSC_WRITE, sizeof(*msg), 0, &t);
+	if (ret)
+		return ret;
+
+	msg = t->tx.buf;
+	*msg = (struct scmi_msg_mpam_msc_write) {
+		.msc_id = cpu_to_le32(msc_id),
+		.flags = 0,
+		.reg = cpu_to_le32(reg),
+		.value = cpu_to_le32(value),
+	};
+
+	ret = ph->xops->do_xfer(ph, t);
+
+	ph->xops->xfer_put(ph, t);
+
+	return ret;
+}
+
+static const struct scmi_mpam_proto_ops mpam_proto_ops = {
+	.msc_read = scmi_mpam_msc_read,
+	.msc_write = scmi_mpam_msc_write,
+};
+
+static int scmi_mpam_protocol_init(const struct scmi_protocol_handle *ph)
+{
+	struct scmi_xfer *t;
+	u32 version;
+	int ret;
+
+	/*
+	 * The core falls back to the version supported by this driver when it
+	 * can't negotiate a version with a platform advertising a newer one,
+	 * and ph->version then hides the advertised version. Backward
+	 * compatibility is not assured, so check the version advertised by the
+	 * platform instead.
+	 */
+	ret = ph->xops->xfer_get_init(ph, PROTOCOL_VERSION, 0, sizeof(__le32), &t);
+	if (ret)
+		return ret;
+
+	ret = ph->xops->do_xfer(ph, t);
+	if (ret)
+		goto put_xfer;
+
+	if (t->rx.len < sizeof(__le32)) {
+		ret = -EPROTO;
+		goto put_xfer;
+	}
+
+	version = get_unaligned_le32(t->rx.buf);
+
+put_xfer:
+	ph->xops->xfer_put(ph, t);
+	if (ret)
+		return ret;
+
+	dev_dbg(ph->dev, "MPAM Version %d.%d\n",
+		PROTOCOL_REV_MAJOR(version), PROTOCOL_REV_MINOR(version));
+
+	/* The message layout is only defined for version 1.x */
+	if (PROTOCOL_REV_MAJOR(version) != 1) {
+		dev_err(ph->dev, "Unsupported MPAM protocol version %d.%d\n",
+			PROTOCOL_REV_MAJOR(version),
+			PROTOCOL_REV_MINOR(version));
+		return -EOPNOTSUPP;
+	}
+
+	return 0;
+}
+
+static const struct scmi_protocol scmi_mpam = {
+	.id = SCMI_PROTOCOL_MPAM,
+	.owner = THIS_MODULE,
+	.instance_init = &scmi_mpam_protocol_init,
+	.ops = &mpam_proto_ops,
+	.supported_version = SCMI_PROTOCOL_SUPPORTED_VERSION,
+};
+
+DEFINE_SCMI_PROTOCOL_REGISTER_UNREGISTER(mpam, scmi_mpam)
diff --git a/drivers/firmware/arm_scmi/protocols.h b/drivers/firmware/arm_scmi/protocols.h
index 8583159059e6..5de22e49f92a 100644
--- a/drivers/firmware/arm_scmi/protocols.h
+++ b/drivers/firmware/arm_scmi/protocols.h
@@ -394,5 +394,6 @@ DECLARE_SCMI_REGISTER_UNREGISTER(sensors);
 DECLARE_SCMI_REGISTER_UNREGISTER(voltage);
 DECLARE_SCMI_REGISTER_UNREGISTER(system);
 DECLARE_SCMI_REGISTER_UNREGISTER(powercap);
+DECLARE_SCMI_REGISTER_UNREGISTER(mpam);
 
 #endif /* _SCMI_PROTOCOLS_H */
diff --git a/include/linux/scmi_protocol.h b/include/linux/scmi_protocol.h
index 3f7cc35eb861..2f50481efc72 100644
--- a/include/linux/scmi_protocol.h
+++ b/include/linux/scmi_protocol.h
@@ -885,6 +885,21 @@ struct scmi_notify_ops {
 					 struct notifier_block *nb);
 };
 
+/**
+ * struct scmi_mpam_proto_ops - operations provided by SCMI MPAM Protocol
+ *
+ * @msc_read: read the 32-bit MSC register at offset @reg of the MSC
+ *	      identified by @msc_id.
+ * @msc_write: write @value to the 32-bit MSC register at offset @reg of the
+ *	       MSC identified by @msc_id.
+ */
+struct scmi_mpam_proto_ops {
+	int (*msc_read)(const struct scmi_protocol_handle *ph, u32 msc_id,
+			u32 reg, u32 *value);
+	int (*msc_write)(const struct scmi_protocol_handle *ph, u32 msc_id,
+			 u32 reg, u32 value);
+};
+
 /**
  * struct scmi_handle - Handle returned to ARM SCMI clients for usage.
  *
@@ -934,6 +949,7 @@ enum scmi_std_protocol {
 	SCMI_PROTOCOL_VOLTAGE = 0x17,
 	SCMI_PROTOCOL_POWERCAP = 0x18,
 	SCMI_PROTOCOL_PINCTRL = 0x19,
+	SCMI_PROTOCOL_MPAM = 0x1a,
 	SCMI_PROTOCOL_TELEMETRY = 0x1B,
 };
 
-- 
2.43.0

