Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553100;
	b=rLVxsBVyol14xesJy6BymRtYb7/7ZQbVMLwliqsH64Qjg0Un/u1XeMojPw2nchNEP8fZ
	 Abz2YRzeWnMHpwG/ES/MqXMpssPajB5Qf3czcDw5I/IBgVZSKdQ4pDJULuaU/EO2cn0Ey
	 FS0AxeEqKoCnVvZLXAoXbLshoSS6sHHLRbzipiO8k5RAm+LDVXfwqbAWEcfzP/9sbyByq
	 Jm3MC5+q2FEtRE40eDBLE7cD+bop5Po0TTuZoQ6BmwzNQrRDkst9oheUbCRUcxImHJgvd
	 yH1qRfOZJxqB/ZFnAlLjz0zdjUQTzj6p2d4F6v8MSVy1cAvyNQNUhfhqwG2In3SNCgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553100;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=B7b0iBeR8DUUUxH3QYBxoU16zQZppk9D4bzrrG7UP74=;
	b=Yo04KpqzpU2vtWZTQp4MpRLxfgyue8MMpMBEvcNOrkWQ0NQjD30Udfv9xpvre6Cfr1cs
	 vJfDHe3IMSguf2QAwoj9xcx/oDgeoisYWYv2ZRwZ83YxjNVHz3CzoL7SafTv9mtybaFFu
	 GShgEKBk7kIvY3/+bO5W29ccZBXxsaHgM/bIZQOWkJmeL8hZf6aogRIImnAr56PAY4fTQ
	 6O8kCj7PdRgxPhJBPKElQkMhrhX0Em04DvbfasjYrkfO6t8KXgBj5c3uRd7F/jaM+eX/x
	 dTs5tNEwqBRDR0djut56OaqX3F5ntyKr09/ETSzh+y3Vb/DaJnj0tgksncUMi6mLm8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Z0MimH52;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5A9C3606A335;
	Tue, 29 Dec 2026 14:04:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A9C3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Z0MimH52
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8ED83143D;
	Tue, 29 Dec 2026 06:04:55 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8358A3F673;
	Tue, 29 Dec 2026 06:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798553098; bh=iHGvDnIIWdGSw7HMfCc7oaxzvSj7IacUqm7YbZiI+1I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Z0MimH52ij6U/Yl36RFBBVZdrS0o4UOYJuzgWaduy9K4wdFrKzvWBUGM9+n4UgK94
	 QLAhELPc+yePd1WosmXuR/1D4hoBMF8Jx9zN2D8yVjvSvqCWoNqwPmb+SfpK+BL+Dn
	 mR9F3mz/ArNjYyHqGjRg+2Wc4nNu0QT9z5mu2Vm8=
Date: Tue, 29 Dec 2026 14:04:42 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: Xin Liu <xin.liu@oss.qualcomm.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
	bigeasy@linutronix.de, rostedt@goodmis.org, clrkwllms@kernel.org,
	jenswi@kernel.org, sumit.garg@oss.qualcomm.com,
	justin.chen@broadcom.com, tingwei.zhang@oss.qualcomm.com,
	jie.gan@oss.qualcomm.com
Subject: Re: [PATCH v2 0/4] firmware: arm: scmi: Fix Raw mode channel lock
 release on PREEMPT_RT
Message-ID: <azO9-rCblOu9tiMd@pluto>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228075119.171128-1-xin.liu@oss.qualcomm.com>

On Mon, Dec 28, 2026 at 03:51:12PM +0800, Xin Liu wrote:
> The mailbox, OP-TEE and (non-atomic) SMC transports take a channel lock
> in .send_message() and release it in .mark_txdone(), and use a mutex
> for it. SCMI Raw mode calls .mark_txdone() from its deferred worker,
> scmi_xfer_raw_worker(), so the mutex is released by a task that does
> not own it. On PREEMPT_RT a task writing two Raw messages back to back
> then blocks for good on an rtmutex it owns itself ("rtmutex deadlock
> detected"); without PREEMPT_RT, CONFIG_DEBUG_MUTEXES and lockdep warn
> about it. Details and traces are in patch 2.
> 

Hi,

LGTM.

For the all series:

Reviewed-by: Cristian Marussi <cristian.marussi@arm.com>

and limited to the SMC/Mailbox hardware:

Tested-by: Cristian Marussi <cristian.marussi@arm.com>

Having said that, let's see what Sudeep thinks about this, BUT you
should repost on -rc1 next week.

Thanks,
Cristian
