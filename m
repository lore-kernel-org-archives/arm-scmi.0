Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110069;
	b=FL66Tv1f+lePZ3wV3Tel+FP/Y5oXEgO6BTbxcFsKOpGArTUArr7sBV195orRS+H8nyWc
	 LlEUvosI9uJIaxVL5h3ZYGgVdPVDgYSvasa0/no6tT6f27p2eezgPZkrdKMhdTsS+L/jQ
	 dXJC02haGN8/Hc/Dt0QEZUSWHQix3CCAfnklq1utmKXcFkrIMnpXP9VPLrLayKqOWh5qB
	 i8AhqL9VImAar5fjCeXyfLq+6xCF80M4CZMeb4gNUSEQZnHyj0DkfWo2Mbjujwb9CXFiL
	 AhOaxSJEMaxh9G28mQektIfe8WCi02Rx0xaQzagck7slZIvlOaGl1EOG8DR6OzqwKRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=c9ed3SnLIZtCy6OYtNzbhCKRAYnYa5nSey8Hrx2PzTo=;
	b=r3iQRclSG9OAXT2/0QgEFvybpaoeHkRcXIILMjA9RBD5Fq1ISHQiAKBoUC1Os3pSMW1b
	 1rvwP/eUt+bfuqcbKkmGl2LVf9gEEs/RiUdyNCIcjCKZ3ybW/PK/a8GjLr79xOPPwsLCb
	 NbrrLeyjSAOwhiUyT9yFRNcoKUD8s54QmM+Se7mOAkUoM3NFWk0gYrPH9RkRMmiYyJacj
	 pylPxurdbcsbUtDzK8beX8IyZymjuBPSGzjj3jQzhKBCoGVCt3m8zQsF+1s9nRLYfWBij
	 dkL1igmoGgCIMFKzAtvr1SUx+iEFYcVOhqwqNT40N3yXz9NldVfpvEL2n28K9YIgk3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BwRAWVyf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GAmctM+J;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 144B4606A320
	for <arm-scmi@vger.kernel.org>; Thu, 24 Dec 2026 11:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 144B4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BwRAWVyf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GAmctM+J
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93cYe2756051
	for <arm-scmi@vger.kernel.org>; Thu, 24 Dec 2026 11:01:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=c9ed3SnLIZt
	Cy6OYtNzbhCKRAYnYa5nSey8Hrx2PzTo=; b=BwRAWVyfp/u7tpoAWobscWOtDcv
	R40uTaIk1rEy460H8BCBSh3yIKTHgcGQijUnpcr9z6o3mIqvjC/las9vQtgxAXdi
	fp1zRZxgv6fmIt1skfoQRtQKFCz74ET68r8xJTTgawd2dcUBio+XW3TTmYSGbUBq
	veAjQg8u/6tFXXgWcTaqCI+hUWbrL4yKDD/uAf7TG5HRvw2Cs7iHpfrpq3xPg77P
	T34XXpNuOeXb4Cdjkd+e116OZgyljkJ/9d71SAFnz7JU9XyIFCIPyKs0yOXjJWVq
	DKP0/KYBiLSsRbNh7M2MdNmqRhEBsE4XS3EcIwCdB7uC714L4dSruu8iluA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw727f8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <arm-scmi@vger.kernel.org>; Thu, 24 Dec 2026 11:01:07 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f77b3446ebso32038445ad.3
        for <arm-scmi@vger.kernel.org>; Thu, 24 Dec 2026 03:01:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798110067; x=1798714867; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c9ed3SnLIZtCy6OYtNzbhCKRAYnYa5nSey8Hrx2PzTo=;
        b=GAmctM+JfoGWjktbKAdiYv52YvrzHLKi3EIohtfMDySCtXDapoRFwXgslq7W1/jQqC
         Dixz2cdGsGzLvWFB0yi8vfDcY1mkamP1MpgJFN+ItHG3ygyeEelxCVcJkpnGOfubREt7
         omU8jAQnJNo8D+fRoL5SiFoNlzJ8S2Hoj1S45+MFjd80DBuWpY8rksd4CzacpywMqF3p
         xEIl+QCkE+Ko+TRS2+OwdgDqTdPwGO5+0J3kOkVQmrbNE5HcDt9KNglj5JhdzT3GE9qC
         qo3Wv8FYlWR81v9vqNTzlkA0uHqFkkxQic2IpY2nSBDKNXd5xW9a8aZ23QhuJgODwKh6
         D50A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798110067; x=1798714867;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c9ed3SnLIZtCy6OYtNzbhCKRAYnYa5nSey8Hrx2PzTo=;
        b=m6VrdGXG5CnngUOqd440572S7ZTXNqN9LEK2ThlMVeqo/shmmvd5zmzLnhgvOqIp6L
         q4nRnaTp9trh6L5wti5Ld4o+mXgH42288nmgCo7HuDojal5VJB6GnhLxSBy+q+A+uoTg
         j9kqKb8BELJLkpYtfaGJWgGkePEFiD5ZhoqZOTw++Wpn189Uo7HdryGckWYvVpcvQHx1
         lbMSJWnjdu4D/XPnkOZgtJLQXlBJITv3WDpbYq8b/iKWaF2jHKq+vVk+ZUKMzfPVK4Ns
         51PlEstXZNhdkDgGfvuNxse13dnLU++TzafwPbPzKRXl01pzBAqVQGr9ViH8Ykeg932w
         wd1g==
X-Gm-Message-State: AB4q+uG5IJty3C9qvL5PEiC10VZjkxlIsJsPvXUs5YBCQLzqb/Jdf/no
	Q1mTm6sncDL6GeSOdMWL+bldyKPO7ixgFdnWDzgkaGVU2vLEWy/ViuKIdqaY6UB4vKwxqWF9Jo/
	E0ZbBtr7AvXkIjkNaEi3mexsX/gDLCrAwFZoeXNAz9yfSoEK04Rfi80GUAedkDg==
X-Gm-Gg: AZFdTZf7H3vIRWVsUdIAG9OymvK81Vw2J1c1bgHR/vxC4zCtmVUnpE8zBqwrLJxLtWn
	ZkwM/cXVdF38jWsrz4N7WkCOcbsiGgUkhjDc0pSaHFWvcSVnCW7mL5EzJEI+Qdcyy8ah/b7Lr6e
	yccXJqxDu/5jm4xOTeE4t0kV+e0isxWM193Gv3f3DEtFuLJAqzY/jha1iWjQ10LKWZUV3r6LrMZ
	+SPvbFqYo6m1zfxdMA7i5fua6ad9Xr5+ydE9kl64WAHT+9Pl4211QJ3pR8qwNDO8NLut6lYyR3u
	ZVyQd/x+ShqYWds5eosdvRBJ04r+GgjybIoPboZwI7pSzpGSobm42fN/qIqB+AUo6wuwSPmm+TD
	/sDqO6zOtwNxUjkeLcXmmKYYHub/QlD8xJMkyefWiQ2n+8EwobqxgjNeu7lxaldFEdAfze9J0AT
	XHs98=
X-Received: by 2002:a17:902:f651:b0:2ee:1f51:32ea with SMTP id d9443c01a7336-2f77232060fmr70239175ad.25.1798110066706;
        Thu, 24 Dec 2026 03:01:06 -0800 (PST)
X-Received: by 2002:a17:902:f651:b0:2ee:1f51:32ea with SMTP id d9443c01a7336-2f77232060fmr70238815ad.25.1798110066171;
        Thu, 24 Dec 2026 03:01:06 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0644bf3sm106783915ad.70.2026.12.24.03.01.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:01:05 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: sudeep.holla@kernel.org, cristian.marussi@arm.com
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        bigeasy@linutronix.de, rostedt@goodmis.org, clrkwllms@kernel.org,
        jenswi@kernel.org, sumit.garg@oss.qualcomm.com,
        justin.chen@broadcom.com, tingwei.zhang@oss.qualcomm.com,
        jie.gan@oss.qualcomm.com
Subject: Re: [RFC PATCH 1/3] firmware: arm: scmi: mailbox: Use a semaphore for chan_lock
Date: Thu, 24 Dec 2026 19:00:55 +0800
Message-ID: <20261224110055.2974815-1-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-287187@kernel.org>
References: <sashiko-outbox-287187@kernel.org>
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
X-Proofpoint-GUID: 3ckNgKx6ivrvFMKdFrHgQrP6n2Gviwe1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0MyBTYWx0ZWRfX1AJY2aRUAqR9
 ZSb8goJ/FNK/WsAwWYB6acqaRb68cFxRq2KLpnEyoS0bvueniP6hLTDhYS0hd8VqCLDQOfsPzR3
 HGXb83oY0wCrfZ46L7X2wy0yvSRpdqRyIWObliUnJibx9SBJt/48AbjmnDSffiWA/vi4Xuuz5l/
 3u3hLrXnHle8OXzcACgt+dWhbqtyr8GOYMOemb6DHglyVI4mU7CplNcZy1guD4MrXKX9z+HdQyH
 gZWZoB8r+AezMTMjC77iV/xkb2Y8TMyz9q1/0TQgc1JUPWmwRhQtsC3t0bpDz4htQkkku9jneZl
 94NIjazmAT1gfxPotjT1JsVw9roNDuD7CC7et85IFngDdf3BWrcouWj8Gl23c5/IWhKTPaCH19Q
 InEX50iwnaZMqj8UCs5IQHKi3ujUCyL4C0ZjOPZeNibEjGh9t/eItcm6ucryz++gAap+hQRl3kL
 Tmw6Z+qil4y4IkR19tw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0MyBTYWx0ZWRfX2expVxp0GTBV
 Ai+uADBgjUoY4mtrxpIgZWPRnWlhdnilb2F4MGLXw7GpMRS6rfU/tHfxx+QkVwUOl6yG3JawVKR
 G5XrrUMYxsTTIF3D/ehEcXxdndwSi7k=
X-Proofpoint-ORIG-GUID: 3ckNgKx6ivrvFMKdFrHgQrP6n2Gviwe1
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2cfb73 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=7gAuxjhtCFJPv6JdQp4A:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240043

On Thu, 24 Dec 2026 10:23:37 +0000, sashiko-bot@kernel.org wrote:
> Does replacing chan_lock with a semaphore regress PREEMPT_RT scheduling
> and locking latency for normal SCMI mailbox users?
>
> Without priority inheritance, a normal-priority holder preempted before
> mailbox_mark_txdone() causes unbounded priority inversion on PREEMPT_RT
> for higher-priority callers on a shared channel, such as the
> SCHED_DEADLINE schedutil worker (scmi_cpufreq_set_target() -> do_xfer()).
[...]
> All SCMI mailbox users pay these regressions even when
> CONFIG_ARM_SCMI_RAW_MODE_SUPPORT is disabled.  Fixing Raw mode to acquire
> and release chan_lock in the same context, or keeping struct mutex for
> normal transfers, would avoid this.

Agreed. The semaphore takes priority inheritance and priority-ordered
wakeup away from every regular transfer, also on kernels without
CONFIG_ARM_SCMI_RAW_MODE_SUPPORT, only to accommodate Raw mode. The same
applies to the OP-TEE and SMC patches, so I will drop the per-transport
approach.

(Adding Sudeep, Cristian and arm-scmi, who were not on this reply.)

For v2 I am looking at fixing it in Raw mode instead: let
scmi_xfer_raw_worker() also do the .send_message(), so that send, wait
and .mark_txdone() of a Raw transfer all run in the worker and the
transports keep their mutex. write() would then only queue the transfer,
which matches the intent described in raw_mode.c of not leaving the
write syscall pending; today it already blocks on chan_lock (and
deadlocks on PREEMPT_RT) for mailbox, OP-TEE and SMC while a previous
Raw transfer is in flight.

The side effects I can see:
- a send failure can no longer be returned by write(); it would have
  to be reported through the errors entry or the kernel log;
- today Raw transfers are already serialized per channel on mailbox,
  OP-TEE and SMC; with a single worker they would be serialized per
  instance, and on virtio and PCC they would lose concurrent transfers;
- a pending delayed response would delay the next send, unless the
  delayed-response wait is split out of the worker.

Cristian, Sudeep: would that direction be acceptable, or would you
prefer another way to keep the lock acquire and release in one task?

Thanks,
Xin
