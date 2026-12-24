Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107330;
	b=hB1AycyEZeSBw0Ip96nYBXRp2VKLvzL6z1rGelP48o/tQG2w4sJ4BCgF4louN6G0CTax
	 0baIlO/MZfT/GmJjqLsJwfEv5RiIvAQ3C9IFGtMAeJTHCXb9SAA/FEVOaE7uU4XclHMXX
	 UKTQM9GyTOInLrFHHemRV78CgsJrk0Z64bEeJDi6r3VX4pXWYCHUA/NTPWUfloXqWxJEc
	 kmRPA6WDfHNMKr23+yoWGknts3P1La6N4t33F/W+wEWUMMn1ZCn1pHU3UtdEfTk2kZlj6
	 BptW0PBrmvfwKHELWMSudnKCKHwxncYsT4u+7gF3S6/uQAINKCefwTHCtc3SPJnj+EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107330;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Rkixsbh4AqcfmdBvsh9YWRUVFJLCjRawPUnEPoW9waU=;
	b=UZ4PfCP1i3HHraJVEV3g60hV9wbm1R5PxaHFElUvOQWRyMf1v74yIzLCeuBtno3Ilfy3
	 +ucWU5xneAtQrM4ggHVsURGGhDGeMmigl1TI1y4tFe7nld1cy+cUvKkBBN36FK/OUEUsA
	 xACL23V0cU+W/BBDkYcanoIFQZmrMmgD4tBCbnSvnAxT73D4jZ3My5B/DPeOQ3YxGITg5
	 zmRM51tA6niY0lySmSOh+8tsjru1FaXtIwgK2QXmQdA1M1I+b3eOz4w+hzNRDn/1FRapy
	 3Oejk4zWO/m+wxZJrFTXrxW3vT8a5U4Ku9bXWJe6zaU9EZOWlO1cT82hBIbjJ3B2znA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DlvA0cWY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fkik6yO3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5879A606A320
	for <arm-scmi@vger.kernel.org>; Thu, 24 Dec 2026 10:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5879A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DlvA0cWY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fkik6yO3
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93kgw754290
	for <arm-scmi@vger.kernel.org>; Thu, 24 Dec 2026 10:15:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Rkixsbh4Aqc
	fmdBvsh9YWRUVFJLCjRawPUnEPoW9waU=; b=DlvA0cWY8eI+TvKDcbFuJFHUcWl
	YesDJAuubIx6cM47p8yfMuNKiPdkNFWj/Fmcw1DNxWOMGtLVA5OYiJQz4PjpfaOw
	Rii+rgtaALOVTJZvsstmZFgbJSs26CXf6imqp5nJB5rksPqO+F+Gs1dqqKrI85cA
	6J4QnzKGTDyiuSgaFRi/u4ifWLVw3oQNCju8FJSaxYaWa8SFZBBSLf7slif9hUYL
	i/iTApt+gPgt2rSSUptBGz/+qoWXETIyzL8M/MweNE1mvzfFce8wdvtLsaZjljGz
	20DkmDwDsbMsLr5H5952YUxb9JG4ddGHT/UZ2BFl1Avvk5IwCuAr5VWqW7A==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbaxc90w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <arm-scmi@vger.kernel.org>; Thu, 24 Dec 2026 10:15:29 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce18f535d81so1343619a12.3
        for <arm-scmi@vger.kernel.org>; Thu, 24 Dec 2026 02:15:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798107328; x=1798712128; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rkixsbh4AqcfmdBvsh9YWRUVFJLCjRawPUnEPoW9waU=;
        b=Fkik6yO3r6ANzVvOC+PuLoQkLhHyVGXlQ8u4VN7SI9YfFALU7D2FwE6qYuQQ/5HpXD
         5bG5S/wpdb9Xh4SRN+3t5CxiyOGlwsA16O3Hofd4bugDokLN8VFo8nz+naCVgFbI2BYM
         d422+6LCzOOlHq4vsbVQoUrLyWSaEdpHMWT/ej+46dQDT5V3IMsmbZ6JrGfKcfPKTS5r
         4xHL+0mW0jy1v7q65g+Xo4GkSHnRAVqmcLKBEoMF9hM8/3mVgCnCgCXBGYVlZ4hMTiqv
         gOWC0P2lKeTj+wAtGqcAcuTKozndqAwD28EAZks1yX9lFMPO+tkostENyXY02WzzLFcl
         nBKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798107328; x=1798712128;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rkixsbh4AqcfmdBvsh9YWRUVFJLCjRawPUnEPoW9waU=;
        b=L0GGD2c/t2u1HzrjragA5GV+gf7GoccLAylJi60gZjI78Yqk5ibudf9SYJHDZfoJEr
         B09yGUwCo0X3BD9gFwiAWyyw4aof2QL51hRI7koiSQ5li6g8Eo9nss+RgP2XGPcmQ/1m
         oyJ4XIF2ZbfQARqWhdQ+aaUbbWoI4N/z7oBOjFiUuJuV8dnA5bV8nDSzwS9BpZCkhB8+
         w8e2e0guqMUPAJJ/2HTsHeP0PO93izMyRdgwmyHAdVRBQHHkz+sTWDEljfyeTJgOyJ37
         FrPRBSLOrL4oGrKkorU4ojTLjQMjYJfuXbbYzgSGuX9EqMRqmOkaqd3FxSPA2/+htJyB
         hIvA==
X-Gm-Message-State: AB4q+uFCeSGnQTjEKbqrVl3A/vHQ8e8su689DAkyQAdWVa4Fc0GOmRKT
	AuneY6hg+kFPzXki80kFLgPvRaFtpaPykJ2ZisnCrZKoL9o8acOvcnqVm2R074LuqgjsWlpz7Du
	29MdtrP8BRulFNIBhJq2GPTMhUYqyDL+VBPV1yADml2qLARPkD864ESGGpnxzLw==
X-Gm-Gg: AZFdTZdTyK0lt0gk1UkBD3Ts5gB4pehx8k5g2TdC/vsvkfiN7Mt1Ois0uLXqjgsUNGM
	XUbPEejt5WTzkP6fZRQEbPfKWUEC0pN+ADifv6aVUEM7eG/mR1hZZfUObCCX2vmpyHAeehGEqsJ
	M5mVUSY35sh3I5Iu+CycW/337itUppChCt/cUwx0c6TDcUEzrDKh9RPtxM+8GFJYzh99C2EXqJG
	dJ0ah3QoBaZjFj466dbeFiFfdYc++06aTu3ksWa90NULrPi2u91MQdh2dKc4mADF0y9dhUOxEdU
	xheL3GMW7RiB6+QzAV0sCqpDO4ugCIvcJ0kVNGBGs1B9+6JObumN+umj7c0qfpla7jT68N+ugG1
	zyoIirgMJ53oODaMSjNVeqeTItGNz0SxhLjMADhkIeDIlB06b21d7zVL/eiP6TcyXh0/cCDUzOn
	odXN4=
X-Received: by 2002:a17:903:37c4:b0:2df:ad58:cf54 with SMTP id d9443c01a7336-2f7721278a8mr73432325ad.34.1798107328116;
        Thu, 24 Dec 2026 02:15:28 -0800 (PST)
X-Received: by 2002:a17:903:37c4:b0:2df:ad58:cf54 with SMTP id d9443c01a7336-2f7721278a8mr73431995ad.34.1798107327606;
        Thu, 24 Dec 2026 02:15:27 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0f80c0asm105993755ad.49.2026.12.24.02.15.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:15:27 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: sudeep.holla@kernel.org, cristian.marussi@arm.com
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, bigeasy@linutronix.de,
        rostedt@goodmis.org, clrkwllms@kernel.org, jenswi@kernel.org,
        sumit.garg@oss.qualcomm.com, justin.chen@broadcom.com,
        tingwei.zhang@oss.qualcomm.com, jie.gan@oss.qualcomm.com,
        linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/3] firmware: arm: scmi: mailbox: Use a semaphore for chan_lock
Date: Thu, 24 Dec 2026 18:15:06 +0800
Message-ID: <20261224101510.787235-2-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224101510.787235-1-xin.liu@oss.qualcomm.com>
References: <20261224101510.787235-1-xin.liu@oss.qualcomm.com>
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
X-Proofpoint-GUID: EQuWQP2f7TohRVswHkjb4U2mrmjOnbXZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0MCBTYWx0ZWRfX7/rQvpD48n+X
 qN9/Bv4GRMr2RsC180OTZUxKfC+wvzFKjiWONfFmbSZF1v8D0NkxdXHXH4GTSiyZ5m5y4SEcD78
 EsnC//T+4r/YlKhoW347+T2JajmLhiY=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2cf0c1 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=GsLh-GQzOUoLrTaVa2AA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: EQuWQP2f7TohRVswHkjb4U2mrmjOnbXZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0MCBTYWx0ZWRfX1TnSBLtIn7B7
 VyxToZYrk7OVZG96DwUg8yADc5FqPpCOaLMLT1aotb1lEHcoQZUdWHspCRU/yFqe0MklXBMvQTr
 vLhMZK63FSDmZ54fsTAtZl0qF9srhxHH92OhARJZd3AZL1+Ifb8rxgJMmY9DSeo+NiDMObW3oNB
 zFKBvq3j5oyzL05jAFnCzvsG+2y94VCW3CoUcQiNYaKm4XpWpuA331w/8tS1DcvmGOCWB/DO8mO
 acVT993pZld23O1G1OHKUpy0NkieVWdOm2Xv2cqjH5rAG7Wihg45z87L/sdhMfjJf3V9K/PrDwK
 jBL7l65k4BS6U9LhbwTDyG1SAmlozwmQgAPsNYFegaj+XbQRz87+PoCOiXEkwLIPfPX4Aiyz3up
 lvybx1VTeHLbvKo8YXv+yfPWMd+LRZ3Bpn0C/Ikkf1yQrEi6HxJ1giCpDOvk9S/3LkVT3W+DIKD
 X+2Yp+ZN4XZXke0Iv1A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1011 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240040

chan_lock is taken in mailbox_send_message() and released in
mailbox_mark_txdone(). On the regular transfer path both run in the
same task, but SCMI Raw mode calls .mark_txdone() from its deferred
worker, scmi_xfer_raw_worker(), so the mutex is released by a task that
does not own it.

On PREEMPT_RT, where the mutex is an rtmutex, a task that writes two Raw
messages back to back, before the worker has released the lock taken
for the first one, then blocks on a lock it owns itself. On a Qualcomm
Hamoa IoT EVK with CONFIG_ARM_SCMI_RAW_MODE_SUPPORT_COEX=y, two BASE
PROTOCOL_VERSION commands written from one shell:

  ( exec 3<>/sys/kernel/debug/scmi/0/raw/message
    printf '\000\100\000\000' >&3; printf '\000\100\004\000' >&3 ) &

trigger:

  WARNING: kernel/locking/rtmutex.c:1698 at __rt_mutex_slowlock_locked.constprop.0+0x158/0x188, CPU#2: sh/1003
  rtmutex deadlock detected
  CPU: 2 UID: 0 PID: 1003 Comm: sh Not tainted 7.4.0-next-20261221 #1 PREEMPT_{RT,(full)}
  Hardware name: Qualcomm Technologies, Inc. Hamoa IoT EVK (DT)
  Call trace:
    __rt_mutex_slowlock_locked.constprop.0+0x158/0x188 (P)
    rt_mutex_slowlock.constprop.0+0x60/0xe8
    mutex_lock+0x58/0x64
    mailbox_send_message+0x2c/0x7c
    scmi_dbg_raw_mode_common_write.isra.0+0x2cc/0x4c0
    scmi_dbg_raw_mode_message_write+0x20/0x2c
    full_proxy_write+0x70/0xac
    vfs_write+0xd4/0x43c

and the writer never returns.

Without PREEMPT_RT the same sequence does not hang, as the second
mutex_lock() just waits for the worker, but the release is still done
by a task that does not own the mutex. With CONFIG_DEBUG_MUTEXES=y:

  DEBUG_LOCKS_WARN_ON(__owner_task(owner) != get_current())
  WARNING: kernel/locking/mutex.c:1009 at __mutex_unlock_slowpath.isra.0+0x240/0x404, CPU#9: kworker/u55:0/148
  CPU: 9 UID: 0 PID: 148 Comm: kworker/u55:0 Not tainted 7.4.0-next-20261221 #2 PREEMPT(full)
  Hardware name: Qualcomm Technologies, Inc. Hamoa IoT EVK (DT)
  Workqueue: scmi-raw-wait-wq-0 scmi_xfer_raw_worker
  Call trace:
    __mutex_unlock_slowpath.isra.0+0x240/0x404 (P)
    mutex_unlock+0x54/0x60
    mailbox_mark_txdone+0x28/0x38
    scmi_xfer_raw_worker+0x9c/0x234
    process_one_work+0x18c/0x2ec

Fix this by using a binary semaphore for chan_lock: it serializes the
channel in the same way and may be released from another context.

Fixes: da1642bc97c4 ("firmware: arm_scmi: Queue in scmi layer for mailbox implementation")
Signed-off-by: Xin Liu <xin.liu@oss.qualcomm.com>
---
 drivers/firmware/arm/scmi/transports/mailbox.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/firmware/arm/scmi/transports/mailbox.c b/drivers/firmware/arm/scmi/transports/mailbox.c
index b12bd07c2867..6f0f008930fb 100644
--- a/drivers/firmware/arm/scmi/transports/mailbox.c
+++ b/drivers/firmware/arm/scmi/transports/mailbox.c
@@ -12,6 +12,7 @@
 #include <linux/of.h>
 #include <linux/of_address.h>
 #include <linux/platform_device.h>
+#include <linux/semaphore.h>
 #include <linux/slab.h>
 
 #include "../common.h"
@@ -25,7 +26,10 @@
  * @chan_platform_receiver: Optional Platform Receiver mailbox unidirectional channel
  * @cinfo: SCMI channel info
  * @shmem: Transmit/Receive shared memory area
- * @chan_lock: Lock that prevents multiple xfers from being queued
+ * @chan_lock: Lock that prevents multiple xfers from being queued. A semaphore
+ *	       rather than a mutex: it is taken in .send_message() and released in
+ *	       .mark_txdone(), which SCMI Raw mode calls from its deferred worker,
+ *	       not from the task that sent the message.
  * @io_ops: Transport specific I/O operations
  */
 struct scmi_mailbox {
@@ -35,7 +39,7 @@ struct scmi_mailbox {
 	struct mbox_chan *chan_platform_receiver;
 	struct scmi_chan_info *cinfo;
 	struct scmi_shared_mem __iomem *shmem;
-	struct mutex chan_lock;
+	struct semaphore chan_lock;
 	struct scmi_shmem_io_ops *io_ops;
 };
 
@@ -221,7 +225,7 @@ static int mailbox_chan_setup(struct scmi_chan_info *cinfo, struct device *dev,
 
 	cinfo->transport_info = smbox;
 	smbox->cinfo = cinfo;
-	mutex_init(&smbox->chan_lock);
+	sema_init(&smbox->chan_lock, 1);
 
 	smbox->chan = mbox_request_channel(cl, tx ? 0 : p2a_chan);
 	if (IS_ERR(smbox->chan)) {
@@ -300,12 +304,12 @@ static int mailbox_send_message(struct scmi_chan_info *cinfo,
 	 * messages are queued up the clock starts on all messages instead of
 	 * only the one inflight.
 	 */
-	mutex_lock(&smbox->chan_lock);
+	down(&smbox->chan_lock);
 
 	ret = mbox_send_message(smbox->chan, xfer);
 	/* mbox_send_message returns non-negative value on success */
 	if (ret < 0) {
-		mutex_unlock(&smbox->chan_lock);
+		up(&smbox->chan_lock);
 		return ret;
 	}
 
@@ -320,7 +324,7 @@ static void mailbox_mark_txdone(struct scmi_chan_info *cinfo, int ret,
 	mbox_client_txdone(smbox->chan, ret);
 
 	/* Release channel */
-	mutex_unlock(&smbox->chan_lock);
+	up(&smbox->chan_lock);
 }
 
 static void mailbox_fetch_response(struct scmi_chan_info *cinfo,
-- 
2.43.0

