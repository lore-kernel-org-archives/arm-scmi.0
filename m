Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444297;
	b=y4B4xovSJrVkCE6C91jlAYW/hIbK/y/45Ngoki8YZOO0mV6K3Ev85rK2eojqwJvKqoXy
	 7m4eCiFSkiXzqVOj481UN6mcSLKPwOCUue+r+PRT0zxtzoai1RTf4eNzHWrx5LcNaBEvY
	 ScMyI7hOZf8gGce8B+f6rY/kJ9DSc0GVOLZkeZ6HtL7qurfB0Jc4jKJVlw0npvLlyPGfR
	 KtY/V/5eVZPHztWpwRUZ3goubdWNyAWjuaxPArj0FTN91uOLjw7JfcfRxlykirHTNS6rY
	 CyDSYj01c7VxERTp9CEoVKVTMKwvnwYwWM9NY7iwAVy7bID8e/Mz0pmTbM6knYWXiGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444297;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=93p+eaudFQTECRgGRvR9t5MgmlrKQxKhuzV1W2jNI+c=;
	b=DAHhOM/CRqxAcf5vwyZ/hANPoe1fznRqN/RiHbB4jLHRpnqcLMZ2bn49+nVswF1IGmoF
	 fJHYHrwJMgA/BlqfNaXehJV6J+mC2zeWXAehEHRA4i65JKIaRVYi1H6lzurEVZxIN/byu
	 hROX+8x5XPUarWzxjXEBgrVRR/W+aZ42MrvtYiSyZy+2ZLJnTix40IgD8JORwgAGVTewe
	 1HVAc/zza+C+ESsak+EMmJabYBfCeOF389OeSxSPj+40GOiPyRjyeFtPWITxO4Q7iblUi
	 MEgGejVcfTKxZPQuuS9Gu06P1FfA5ydxmJLS4ZngVG6FLwsfHg2GcHcjlc1Uux21y9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X2TPgmfP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=giLfmBXY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53085606A31F
	for <arm-scmi@vger.kernel.org>; Mon, 28 Dec 2026 07:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53085606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X2TPgmfP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=giLfmBXY
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pKmW1376794
	for <arm-scmi@vger.kernel.org>; Mon, 28 Dec 2026 07:51:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=93p+eaudFQT
	ECRgGRvR9t5MgmlrKQxKhuzV1W2jNI+c=; b=X2TPgmfP1D0A8CQmhtMCl7wyyHR
	G7n703UFLOHOSs57J6/7mx3Ky/37wGIRc6OpTJA/cIP/OUlkpbVwMqoIZQfOimg2
	+Ob1qa+uf3tiXd3Iml1rPwRJc/zGYkWP9cocpCBBnvnvmJ4e6rP8UVw8b0cJ0pqo
	eNJ+2iDLHWHLvGPmvvLKE15ep/uL6px/hrJVWZszbxbq/5DQwPeKpJ7ShzWJBSEt
	7UWpv3L9BMDairWGJdaPpw+SIjF9mfvZCU9WLs2UBW/mF0Jy4TUH8dHltds9yz1R
	nFzF6LM5Bs/fQ6PKY9I72+PB3sUIVG406gtr9BDK9J/1t7Ik6UtwWMD6IXw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6bfmbqs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <arm-scmi@vger.kernel.org>; Mon, 28 Dec 2026 07:51:36 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bbd16f349aso4329364a91.0
        for <arm-scmi@vger.kernel.org>; Sun, 27 Dec 2026 23:51:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798444296; x=1799049096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=93p+eaudFQTECRgGRvR9t5MgmlrKQxKhuzV1W2jNI+c=;
        b=giLfmBXYIc47LngcpixZO5nZuN/4+k9FGDCzU7nRCvHSPvtWhYcaZFHlgqZOcBOuHg
         SLdXrpfAnvm6POJUsaSwbPi9IXRlc8VltHM1qkicKJlRjls9pZRzsHO1Tly7be9JRi3q
         UIlkfu4koP1xmaZk+KfrQlHdk+jAe6vXKpCnusgHBWF1VdctLnGwJph7UcqW+mm4xvlG
         ONyVt57UfLruoRTYEfNux/RiPfmZmYcpOxjxwo3lMaiQpHR0D9p0lc2yxZDvEQd6RakB
         188nK94xMCYlPcvGikr3OiCWweAYtFUozCz3Ll6ZPTGg6Qs04S0TfB+9EAYiaJXbtyZI
         Xb9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798444296; x=1799049096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=93p+eaudFQTECRgGRvR9t5MgmlrKQxKhuzV1W2jNI+c=;
        b=ntEZ5J428D9YqJa+CzQ+TmzRB8spaTZSzvUlc4d5Cwp+RvhD7RCmSPgn2+YViGK9PL
         A1wmm2MtZtfKpYC0U5py4SyuONh1XmaMlAfkGdB/7bMfQ57IEH9WmVZ+w6GoOU0iV1wd
         +fveYpNLYDzEtQpWQu/cPJmOispH+uWHyw0s2+dyWOsP91aiVR7VOAsz02C2INsqzAIA
         KJFXssZ30vBucQzYM8384fJMSJjgeAgwPDjKe8ReCu5Jti8Dcsj7V6kZJdRzynKJ/+Dd
         DfDqdMJJoY2NQds5SOdryilRJswcR7zRS2Sz/5WJedIqaEuByCjeK055xsiJqpXVboMm
         R3bA==
X-Gm-Message-State: AB4q+uFKb+mVrXoBx1msP4g0lb9E7XJyOqsE51BlN9+1aTEiZerVFUKd
	1m2nX74voomx8MuN2smSqManzQiZCr6etQsVQgK09/IxQfHnlsBAzurvollgbm2YVELBefg+mkl
	GflBMspEcJbTCL6C3/4H9bPdhoJ8wKI0zpre3bBt84Vl3YiqlRd8IDVGiTuk0bA==
X-Gm-Gg: AZFdTZf9NtMe5Fh8li+WuqjUoLHZowZDyhCVZ3deLK2YDOkrO87dX5Fl+f0uE/DmYhY
	PmnpM8+ye98w1bWiM1ud3dxW6gDhMIOlWszAoinMQJBxrEqayT+oKP86/hq89Kl9FN/nEYbHRFe
	nmLFOSSmjYv18RO5IF0xMkJFQhUOcAm7bFPIIJw3mr/RxDRQ+4PTHIq2/+3UYjSMNCGT5PEhdnJ
	DCQ3rT1/sxpWs5mKxiOiMZyHrnvgO0muapq8Ww1TgyISeOh/SkMe3L28zREEnpcwK9qO9q6yktU
	mk4PivFFYPScEQ2EybmlnM4UKcqrYMezDFtCnLgJuz4rVC36jfk2z21YqIEHXWEtpRuKqtFcqo8
	/O6VosGhKc4ALuspF4R+EULENRLDrPN0QH2JQs6DLqv1assDq3s7OAyHs2spvZcAvprrqT498sH
	sPNWs=
X-Received: by 2002:a17:90b:4d0d:b0:3bc:97c2:4625 with SMTP id 98e67ed59e1d1-3bc97c246d1mr1201208a91.38.1798444295588;
        Sun, 27 Dec 2026 23:51:35 -0800 (PST)
X-Received: by 2002:a17:90b:4d0d:b0:3bc:97c2:4625 with SMTP id 98e67ed59e1d1-3bc97c246d1mr1201187a91.38.1798444295072;
        Sun, 27 Dec 2026 23:51:35 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm45426172a91.10.2026.12.27.23.51.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:51:34 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        bigeasy@linutronix.de, rostedt@goodmis.org, clrkwllms@kernel.org,
        jenswi@kernel.org, sumit.garg@oss.qualcomm.com,
        justin.chen@broadcom.com, tingwei.zhang@oss.qualcomm.com,
        jie.gan@oss.qualcomm.com
Subject: [PATCH v2 1/4] firmware: arm: scmi: Add a channel lock that Raw mode can release
Date: Mon, 28 Dec 2026 15:51:13 +0800
Message-ID: <20261228075119.171128-2-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228075119.171128-1-xin.liu@oss.qualcomm.com>
References: <20261228075119.171128-1-xin.liu@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfX92x8wGsT3wSx
 VaR00suVbKXbRgkHtmqzDNQK0uTGA+CpFLaHI4t6wJth8P8EcfQSNfvX1JG8ZjjJ6APIwOAwukn
 gZ7JsFLwDCS5+oLOry1b/Gy3djSOWHDmnW2ViKnzfwjToViloTX40nnlX7qep/hbLepGaWWIXR4
 Q9SK9DRmx07hEPx8P55gZEXsscaT4zHk6FBCvTaL3o3MvOOOXlD5Ab+t/E2F1/RFklHv8sxLSeS
 7J8ofi8EquyrBHQ8/p9JE2ZDdB8oqLtv+FEYVYbFqCJIKZDP08OauL9yjpk++AYoeL3CmM/NbkM
 tfZkb62LFHvu6yW2NlZUIYvrTorCKXflQedfsUIe+iBS4YRlOb8JeVZ6L01KB5emjEkgbBqYo9Z
 U+5CgBA3Dt6ss/+x0NpHSIN4U8X4OdRJqjxwIU7cBeLGCjwVTBrFx7eQKF5ta9mushNr5fnVhs6
 PPXNCsrp5q7rT8hjNyg==
X-Authority-Analysis: v=2.4 cv=YYUodARf c=1 sm=1 tr=0 ts=6b321508 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=b3IeZw3AGro1JLqqQAgA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: fb1TGwCie5zg9ZXhV6D94ddADr7lKIUP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfX4SJC414zfVqb
 NnL4fvJq82RAi8T1tuyd2wJhWaGbOAuCVALYZkcLra3KNzEdtZKW09/5+3YrpKSxThJInMMkLks
 5b4ckPbdY16tGy1G1SFqX+KMoGF35yQ=
X-Proofpoint-ORIG-GUID: fb1TGwCie5zg9ZXhV6D94ddADr7lKIUP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 adultscore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280030

The mailbox, OP-TEE and SMC (non-atomic) transports take a mutex in
.send_message() and release it in .mark_txdone(). SCMI Raw mode calls
.mark_txdone() from its deferred worker, scmi_xfer_raw_worker(), so the
mutex is released by a task that does not own it: on PREEMPT_RT this
can leave the writing task blocked for good on an rtmutex it owns
itself, and CONFIG_DEBUG_MUTEXES warns about it otherwise.

Add struct scmi_chan_lock and its helpers for those transports. When
CONFIG_ARM_SCMI_RAW_MODE_SUPPORT is enabled the lock is a binary
semaphore, which may be released from another context; otherwise it
stays a mutex, so production kernels keep lockdep coverage and priority
inheritance on PREEMPT_RT for regular transfers.

Raw mode is meant for testing and debugging only, so kernels built with
it give up lockdep coverage and priority inheritance on these channel
locks, also for regular transfers when
CONFIG_ARM_SCMI_RAW_MODE_SUPPORT_COEX is set.

Signed-off-by: Xin Liu <xin.liu@oss.qualcomm.com>
---
 drivers/firmware/arm/scmi/common.h | 52 ++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/drivers/firmware/arm/scmi/common.h b/drivers/firmware/arm/scmi/common.h
index cdd6f887fae7..f6a9cfb54576 100644
--- a/drivers/firmware/arm/scmi/common.h
+++ b/drivers/firmware/arm/scmi/common.h
@@ -18,9 +18,11 @@
 #include <linux/hashtable.h>
 #include <linux/list.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/property.h>
 #include <linux/refcount.h>
 #include <linux/scmi_protocol.h>
+#include <linux/semaphore.h>
 #include <linux/spinlock.h>
 #include <linux/types.h>
 
@@ -272,6 +274,56 @@ static inline void scmi_xfer_async_response_disarm(struct scmi_xfer *xfer)
 	scmi_xfer_async_response_arm(xfer, NULL);
 }
 
+/**
+ * struct scmi_chan_lock - Lock held by a transport across a whole transfer
+ *
+ * Some transports take a channel lock in .send_message() and release it in
+ * .mark_txdone(). On the regular transfer path both calls are made by the
+ * task doing the transfer, so a mutex is used, keeping lockdep coverage and
+ * priority inheritance on PREEMPT_RT.
+ *
+ * SCMI Raw mode instead calls .mark_txdone() from its deferred worker, so the
+ * lock is released by a task other than the one that took it, which a mutex
+ * does not allow. When Raw mode support is built in, a binary semaphore is
+ * used instead; Raw mode is only meant for testing and debugging.
+ *
+ * @sem: Binary semaphore, used when Raw mode support is built in
+ * @mutex: Mutex, used otherwise
+ */
+struct scmi_chan_lock {
+#ifdef CONFIG_ARM_SCMI_RAW_MODE_SUPPORT
+	struct semaphore sem;
+#else
+	struct mutex mutex;
+#endif
+};
+
+#ifdef CONFIG_ARM_SCMI_RAW_MODE_SUPPORT
+#define scmi_chan_lock_init(__l)	sema_init(&(__l)->sem, 1)
+
+static inline void scmi_chan_lock(struct scmi_chan_lock *l)
+{
+	down(&l->sem);
+}
+
+static inline void scmi_chan_unlock(struct scmi_chan_lock *l)
+{
+	up(&l->sem);
+}
+#else
+#define scmi_chan_lock_init(__l)	mutex_init(&(__l)->mutex)
+
+static inline void scmi_chan_lock(struct scmi_chan_lock *l)
+{
+	mutex_lock(&l->mutex);
+}
+
+static inline void scmi_chan_unlock(struct scmi_chan_lock *l)
+{
+	mutex_unlock(&l->mutex);
+}
+#endif
+
 void scmi_xfer_raw_put(const struct scmi_handle *handle,
 		       struct scmi_xfer *xfer);
 struct scmi_xfer *scmi_xfer_raw_get(const struct scmi_handle *handle);
-- 
2.43.0

