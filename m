Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444293;
	b=GXZAt+i69gcblJW7HB674UMldv/05ZvC6D9qPPKh8cSfTczHPStD29s5ILKOWWVYF/cE
	 WZwcbt8CKl4qs6WqHYf7jjx1MIeRLLDvWMNcgldWRHsmRZK+d/8yPkFHL1iEgK10UNN9I
	 bxvXDFWmrCFw4ULfY8WFstezVu31dwJIJ9dPQ942sKVpGeu2CCGXBKtNJAATJuWT+Nx3r
	 o5IDaq/tVBGwhL6Yxv2pqlqXoXku6JMs7CMdO0Q65Y9s85fL9rb9O7EzRqcC3+9SvNQe5
	 ISY5mMkL/cF/63QEPtZfKxkXwiDBfT5nKx/lNBGUObdGC+nUDx89ePMsk5ClT0O62uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444293;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pwoFrLUm9nhB/hxM91iuWBTHkHoTD4LwOBDHhhRxq8U=;
	b=Ye1K90R2BVtFZ7F7EuvPHhBXpmTCvCeuCWqlK6K7l5ilq3b3qePqFU7ZvLNx+JlL7bhT
	 rVGYTZzluLQ9FDFA+7yqMk+HsXLSFt4a89Cnt7dCGGuZMSli5+hcGVkYc65s+PhJrbfoY
	 YNry67jw93BH6LKebFQalHfRQrgik3HtNGPHKsYqOfPnR+e6WzhC5NHVie30UNLNfLDDe
	 jdvsBbYxL6SGUgYSnEhah7I1MTjCLdiAGFgndXTIeWphHnbK2JTYbJQkv1WE+IauditkD
	 OCJcG7pLpvhR76IXlW5PbfSIAfuXUsnE/JE3sXRXxJaN5/6ZhrXIjIQIVWRB7j0eMTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EOi+6qge;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h6noG2k5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1401606A682
	for <arm-scmi@vger.kernel.org>; Mon, 28 Dec 2026 07:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1401606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EOi+6qge;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h6noG2k5
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pEh72109772
	for <arm-scmi@vger.kernel.org>; Mon, 28 Dec 2026 07:51:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=pwoFrLUm9nhB/hxM91iuWBTHkHoTD4LwOBD
	HhhRxq8U=; b=EOi+6qgehuGExjP8fUzDhx0eT+1EctzJxjs/UQHJ4D28KequdjW
	68jwIWVRXaYDyh163nL5WVoZ1ye9fCRMqOLebQ4wn0nFkyyv5qH/KVPEbb/u53ur
	MJTZ6VP61D99xLAac7G8i5PJEFdjZaoFMdveZGsSfWV6/Ut21Z1m7CkO6YzmcnHC
	xAtM58on6tlwoLpH8iCpoYCTzw5uwr+9DtwoctxI8tyj2dtappk8Jp0EOkYFApqK
	UU35tTkW3N7cyGz0ccmHD+9rEuR+IvhT95LQAyijkSzZyjfidgTddF5PUnqUvi4W
	l9v35KFnpAA0vsaWnM/t8tRsdkt7pF6Kxbg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5y7me8d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <arm-scmi@vger.kernel.org>; Mon, 28 Dec 2026 07:51:31 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bb94cdd277so4603910a91.2
        for <arm-scmi@vger.kernel.org>; Sun, 27 Dec 2026 23:51:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798444291; x=1799049091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pwoFrLUm9nhB/hxM91iuWBTHkHoTD4LwOBDHhhRxq8U=;
        b=h6noG2k5QGeqI/8PdbIVWX43TjpLz6cMFdl0u9/q9x1+A8qd+i8spKaLCXNp/VA3FW
         ql5cXD5FHkjlwX8mHfnwVw1tqNBa0tAgRlC1q5RcUwBiBJNqo1t8Tsq1RGpH6g2yoTwc
         krFy/qpZIs7hwiBSOcgZNv0m+1zECu2qGi/AD7dKXuMH/Ma6XUW5uldh1hXtnls/Nu74
         i6yVGhuK0eRXVMwwrrd0n7zF/lt+0h1v86/EFoUy15xniHXfvGNvPRj1Sj6SbvDOmN8Z
         5wrfE6UEz+q+Xkk5+Zc5LlluJ/6Ko2WDaP3GcdwvofMUFqzIT+uumnLur5F/3l9gP/oL
         iRrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798444291; x=1799049091;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pwoFrLUm9nhB/hxM91iuWBTHkHoTD4LwOBDHhhRxq8U=;
        b=Hsv3P4wdXPahxldRCPdbcVMiIcUv2RVNxYF5mgsCf8Wc1zFEXNWiVwx0xWaRnxHpEK
         KfGWZlPnmXluObwj/D+WRL+C1/2THO/mtXaCGuKC6Z+Kl9YGmjZ2LzHROsvSO1xdtRFD
         uy0T0LDlg6HXP/quFK1ydoL77wa/5qIl4sfv3luIxweXVi6/nUnR77xNw34PtSFJ5G8K
         kFhWOhbHtdtLuZA4JoaLRf6shYUnRNPUICvqKllT7pgBIJoqh3s+0ZP84iDLxxgzrs++
         NaO7yGF0tISKHBitAMblgyt9dd2xziJwSeRL06LprGatGQ8ldg2QlIbfq+k7eaYGq5KX
         W0EA==
X-Gm-Message-State: AB4q+uHCY7QazQi3G/pJmk/uNQ+uYsvWekgTCgYyRWNSAw9izxD2M9EE
	+eGmcm0pi358AFSNCYAVRkbbVPS/edWqRDpN3UNG5TB2ZsOpLF4xe12jx39jfv/qiQXj5N/R3IO
	lR96ghIJ/5W2ZylH/oKBB/zbKuWF/DDK83qAQyJrUKO/2igH1uznwSSJ7hiG74g==
X-Gm-Gg: AZFdTZcPlgPRGkjFOBqCR1f//knP3M9xrra6tFd28+EiIx2i6OSDdykV1ZQRmZ0T/Ix
	Bm1zwpcq9UOD9IzW2AOv+rgXkFNz/iZMuoGrwqJTzRVPjM4ZcenSyFH2wQfi7sJ9RFC1Pc1TKGu
	hnKf4E9Vb1y6+1F89rVWzgWkIPgV+x9+WBBp50YuHQdkzZUN4QQe3zRKmK/X1ToE2hUdI/WGAMU
	mwke5H9YPrwUroDtOiC+zmI+/FQoaTjdfvQzSpZ43qdM3hprqZYbazE4w51BuR6TiU0idaJNeIY
	qm9upzXY51wJg1GQgISG6nk4B2Co4zvCLUhpTRLUNXft0Mij0UmSrD/31wLisB53YFEoYRpT9rH
	Q533yjgTS2qR9EiN4e+JVmnvyjdaWUPFlMHsk76h1+7daRDPrelWNQ40+M17cIMm/5s0pnLhBD8
	fai1c=
X-Received: by 2002:a17:90b:48d0:b0:3b9:bf02:3369 with SMTP id 98e67ed59e1d1-3bbbb46f5f6mr12134123a91.30.1798444290537;
        Sun, 27 Dec 2026 23:51:30 -0800 (PST)
X-Received: by 2002:a17:90b:48d0:b0:3b9:bf02:3369 with SMTP id 98e67ed59e1d1-3bbbb46f5f6mr12134109a91.30.1798444290030;
        Sun, 27 Dec 2026 23:51:30 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm45426172a91.10.2026.12.27.23.51.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:51:29 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        bigeasy@linutronix.de, rostedt@goodmis.org, clrkwllms@kernel.org,
        jenswi@kernel.org, sumit.garg@oss.qualcomm.com,
        justin.chen@broadcom.com, tingwei.zhang@oss.qualcomm.com,
        jie.gan@oss.qualcomm.com
Subject: [PATCH v2 0/4] firmware: arm: scmi: Fix Raw mode channel lock release on PREEMPT_RT
Date: Mon, 28 Dec 2026 15:51:12 +0800
Message-ID: <20261228075119.171128-1-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-GUID: VfJqi-sAcfE1dIS2lqYR2WYXUqBlP9tw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfX/B/wy6qeTO35
 u5us6EOYwMu22fWh9LLiv4lSEko6+iEZCmBo7lXqC4i+qdXaGO7LR5PeyXc8lw6BwozDh0ikRAj
 903eo+HlLDGjm+c5zyRZWHTM+pS2uLR7ql0A6dgzSt/nm1qIsXeJvRO+l1pqCF9L4XhdhXz68Pu
 /Pf/e7M2jOU3lOZkNmQMNtXxTB9evT7cwuj0EmpcvCO85Oad4Z2ZOHUpMOo0YrItPfUojsFYR6E
 5vs4/qXmahB3uS5BZp0gGXgDlhb+okEoV4VHxgRu0FLWZj4dMb0tB9B2kb7gdLSnSBThRNUPK/v
 h+IBVNWJiEQm/Dra2q1hCVXhl/exqGlt0A+d3XuDVKwZBfAJ1lbfIqvoc+PZ1QM1cuZ3R7EFMEa
 7/1a/oJT4KY9LxL4a7U7p4GlgZYJETC19Y6a62cuek3IpGfaqEmRGzvN02S9ziN7LevhA6Pavd2
 L+gmkv/40AG3noVdV3w==
X-Authority-Analysis: v=2.4 cv=M77YuCws c=1 sm=1 tr=0 ts=6b321503 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=xMbRct2yWI54knKK2E8A:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: VfJqi-sAcfE1dIS2lqYR2WYXUqBlP9tw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfXy4c+WSDOsE5g
 Y6E4vnA+lYmXYvwwKCJQx5V6ljjHCUnTabgY8qrrEmb/2fLGbCmjB4WowJm8nTh+2NX0PKMgFHE
 rmYK5dC9JkFyy3C7bZxqNhsh5Rl4g4k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0 adultscore=0
 impostorscore=0 spamscore=0 suspectscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280030

The mailbox, OP-TEE and (non-atomic) SMC transports take a channel lock
in .send_message() and release it in .mark_txdone(), and use a mutex
for it. SCMI Raw mode calls .mark_txdone() from its deferred worker,
scmi_xfer_raw_worker(), so the mutex is released by a task that does
not own it. On PREEMPT_RT a task writing two Raw messages back to back
then blocks for good on an rtmutex it owns itself ("rtmutex deadlock
detected"); without PREEMPT_RT, CONFIG_DEBUG_MUTEXES and lockdep warn
about it. Details and traces are in patch 2.

As suggested by Cristian, v2 keeps the mutex, with lockdep coverage and
priority inheritance on PREEMPT_RT, for kernels built without
CONFIG_ARM_SCMI_RAW_MODE_SUPPORT, and uses a binary semaphore only when
Raw mode support is built in. Raw mode is meant for testing and
debugging, so on such kernels the channel lock gives up lockdep
coverage and priority inheritance, also for regular transfers when COEX
is enabled. Patch 1 adds the lock type and its helpers to common.h;
patches 2-4 convert the three transports.

Tested on a Qualcomm Hamoa IoT EVK (mailbox transport), next-20261221,
on PREEMPT_RT unless noted:
- Raw mode with COEX, without this series: two Raw writes back to back
  from one task hang at the first try;
- Raw mode with COEX, with this series: the same two writes 20 times in
  a row complete, no WARN, SCMI cpufreq keeps working;
- the same two tests without PREEMPT_RT, with PROVE_LOCKING: without
  this series, the first two writes trigger "lock held when returning
  to user space!" for smbox->chan_lock; with it, 20 runs give no
  lockdep report;
- Raw mode disabled, with this series, PROVE_LOCKING: the channel lock
  is still a mutex (the transports' instructions are identical to the
  unpatched ones), and lockdep tracks it without reports. Priority
  inheritance could not be exercised there: this platform only has the
  perf protocol, and cpufreq uses its fast channels.

Build tested on next-20261221: arm64, W=1, with and without Raw mode,
with and without PREEMPT_RT, SMC with and without atomic mode, OP-TEE
built-in and as a module. Not tested on OP-TEE or SMC hardware.

Changes in v2:
- Drop the unconditional mutex to semaphore conversion: use a semaphore
  only when CONFIG_ARM_SCMI_RAW_MODE_SUPPORT is enabled and keep the
  mutex otherwise (Cristian, Sashiko)
- Add struct scmi_chan_lock and helpers shared by the three transports
- Link to v1: https://lore.kernel.org/arm-scmi/20261224101510.787235-1-xin.liu@oss.qualcomm.com/

Xin Liu (4):
  firmware: arm: scmi: Add a channel lock that Raw mode can release
  firmware: arm: scmi: mailbox: Use scmi_chan_lock for chan_lock
  firmware: arm: scmi: optee: Use scmi_chan_lock for the channel lock
  firmware: arm: scmi: smc: Use scmi_chan_lock for shmem_lock

 drivers/firmware/arm/scmi/common.h            | 52 +++++++++++++++++++
 .../firmware/arm/scmi/transports/mailbox.c    | 10 ++--
 drivers/firmware/arm/scmi/transports/optee.c  | 12 ++---
 drivers/firmware/arm/scmi/transports/smc.c    |  8 +--
 4 files changed, 67 insertions(+), 15 deletions(-)


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.43.0

