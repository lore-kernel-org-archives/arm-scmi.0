Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798398306;
	b=AzNCm9CwNHetNx19mdUHT9j+ubR0kpQlvoZFiERWMBMwlf4yeXjEJReRmE1GyB4r3CQJ
	 RLP5GuU/uAdSlDIk+AE+ccYpUP6zshVJxTDZYdLSQKCsLAR1b+YNz++/43XiOFS3vn4CA
	 NEzdlm1i4LfgQDMtqYorj+URDldqucc6zpLyazRIsmZtz67Ksn7aGY94ATU7iO7JHrX5M
	 F5xUdm6DyXwVs/eFDu6JMuu9aZHzGwuILRVmQQo0FY6vv7OmrUo15sBUSVaHqC6CLYo3x
	 e+Q+xa1VeOeCC3cuAtW6FkzLcIXuEchgobdB3r9nrPXaRv+sXAv77wm8RQ9P4dfyLcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798398306;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=yol43wGxwaohZsK7PcYQZrI4UCUbk1eobvGPpI1beOg=;
	b=RKNn5toxZlW3P0xz+1Wu6REo7uc5Il9lLtQg6eS/w0b0YFEwAMQ625DZK+fOWpl5lJF0
	 mFIo3aQcpDT26aafonmu9XEFVfxLtOks+SRNVr0SDXTp9GMubuYcN1zzPrUuTXnTSjAlU
	 xGLVq04ffPXXTyt8N5aAzwfn97oy6sUxRmK1ytn8oVNjQPHXd8kS56TcxeGOLczoSDeij
	 ghNY2Ogld+aksEn2akbNAaB29FQrMq5d7HledNDJMxlt18wvk2l9vLhLCU1QUsv3F++wV
	 /GVtylp+aJ0Sf2VC2AAqHe1wG4UHsKtLe6SyA8F4ojD6lzoFTBhEN+PxRmvE963JNRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Gvk188a0;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F4232606A31F;
	Sun, 27 Dec 2026 19:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F4232606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Gvk188a0
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4A296497;
	Sun, 27 Dec 2026 11:05:01 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 652453F632;
	Sun, 27 Dec 2026 11:05:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798398303; bh=lzgxbJWyHWexuK7s8pNJ9Pv99y9vfl2az2fGmbDU6Gg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Gvk188a0g5WtbvJxaPP3bkxt/s3PSzzw2Ag5twKl8N2XONow3d0NE605LvF+NsWeH
	 HMZ4PaXqS+TsQuu61InZs4OYarXmgOZEi4ovXwCj+IQ/CKBLppvSOL3cxRfZOlhGPy
	 Z5H3wz36eEf2r2U4dwaqePMGT1og2C838xPquVa8=
Date: Sun, 27 Dec 2026 19:04:51 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: Xin Liu <xin.liu@oss.qualcomm.com>
Cc: sudeep.holla@kernel.org, cristian.marussi@arm.com,
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
	bigeasy@linutronix.de, rostedt@goodmis.org, clrkwllms@kernel.org,
	jenswi@kernel.org, sumit.garg@oss.qualcomm.com,
	justin.chen@broadcom.com, tingwei.zhang@oss.qualcomm.com,
	jie.gan@oss.qualcomm.com
Subject: Re: [RFC PATCH 1/3] firmware: arm: scmi: mailbox: Use a semaphore
 for chan_lock
Message-ID: <azFhU7PpmaItADQY@pluto>
References: <sashiko-outbox-287187@kernel.org>
 <20261224110055.2974815-1-xin.liu@oss.qualcomm.com>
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
In-Reply-To: <20261224110055.2974815-1-xin.liu@oss.qualcomm.com>

On Thu, Dec 24, 2026 at 07:00:55PM +0800, Xin Liu wrote:
> On Thu, 24 Dec 2026 10:23:37 +0000, sashiko-bot@kernel.org wrote:
> > Does replacing chan_lock with a semaphore regress PREEMPT_RT scheduling
> > and locking latency for normal SCMI mailbox users?
> >
> > Without priority inheritance, a normal-priority holder preempted before
> > mailbox_mark_txdone() causes unbounded priority inversion on PREEMPT_RT
> > for higher-priority callers on a shared channel, such as the
> > SCHED_DEADLINE schedutil worker (scmi_cpufreq_set_target() -> do_xfer()).
> [...]
> > All SCMI mailbox users pay these regressions even when
> > CONFIG_ARM_SCMI_RAW_MODE_SUPPORT is disabled.  Fixing Raw mode to acquire
> > and release chan_lock in the same context, or keeping struct mutex for
> > normal transfers, would avoid this.
> 
> Agreed. The semaphore takes priority inheritance and priority-ordered
> wakeup away from every regular transfer, also on kernels without
> CONFIG_ARM_SCMI_RAW_MODE_SUPPORT, only to accommodate Raw mode. The same
> applies to the OP-TEE and SMC patches, so I will drop the per-transport
> approach.
> 
> (Adding Sudeep, Cristian and arm-scmi, who were not on this reply.)

Hi,

thanks for looking into this....

I had recently indeed noticed that issue with RAW since it as you
mentioned is flagged out by debug mutex feats:

root@deb-buster-arm64:~# ./scom 0x14 0x0
[  139.073909] arm-scmi arm-scmi.1.auto: Resetting SCMI Raw stack.
[  139.085275] 
[1798388938861][00]<<==[RESP pt=1[  139.086840] ================================================
4 msg_id=0 seq=0 payld=0x0001000[  139.095407] WARNING: lock held when returning to user space!
0]
[  139.103873] 7.4.0-rc1-00054-g0f0349f0220c-dirty #2 Not tainted
[  139.110410] ------------------------------------------------
[  139.116117] scom/267 is leaving the kernel with locks still held!
[  139.122255] locks held by scom/267: 1, last CPU#3:
[  139.127090]  #0: ffff000807d17d40 (&smbox->chan_lock){+.+.}-{4:4}, at: mailbox_send_message+0x50/0xd0
[1798388938912][00]==>>[CMND pt=14 msg_id=0 seq=0 payld=]

Anyway, I have just tested your series on mailbox/smc transports and
worked fine for me...before Sashiko kicked in :P

> 
> For v2 I am looking at fixing it in Raw mode instead: let
> scmi_xfer_raw_worker() also do the .send_message(), so that send, wait
> and .mark_txdone() of a Raw transfer all run in the worker and the
> transports keep their mutex. write() would then only queue the transfer,
> which matches the intent described in raw_mode.c of not leaving the
> write syscall pending; today it already blocks on chan_lock (and
> deadlocks on PREEMPT_RT) for mailbox, OP-TEE and SMC while a previous
> Raw transfer is in flight.

One of the aim of RAW that justified the current design was to be able
to inject messages at will BUT re-using as much as possible the same
code paths of the core SCMI stack: the reason for this was, more than
avoiding code duplication, to be able to use RAW to exercise the core
stack and so be able to test basic functionalities related to SCMI
message handling like routing, timeouts, late replies etc etc, by
injecting crafted messages...

...so the more you move away from the core stack code to implement RAW
functionalities the more we loose the capability to test the core stack:
IOW the risk is that while RAW will work fine (better) for some generic
protocol layer test and debug, any kind of core testing will become
impossible since you will end up NOT exercising anymore the real core
code but the alternative RAW transmission stack.

> 
> The side effects I can see:
> - a send failure can no longer be returned by write(); it would have
>   to be reported through the errors entry or the kernel log;

This is already really bad for the existing tools since the synchronously
reporting of write errors on th write syscall is pretty much natural.

> - today Raw transfers are already serialized per channel on mailbox,
>   OP-TEE and SMC; with a single worker they would be serialized per
>   instance, and on virtio and PCC they would lose concurrent transfers;

This is even worst because RAW is indeed one way I had to exercise
parallel transport and concurrency using transports like virtio...

> - a pending delayed response would delay the next send, unless the
>   delayed-response wait is split out of the worker.
> 

This again would have a perceivable impact on tools...

> Cristian, Sudeep: would that direction be acceptable, or would you
> prefer another way to keep the lock acquire and release in one task?
> 

While I appreciate that this is a behaviour that must be fixed without
impacting normal users, so the semaphore is NOT an option given the
Sashiko remarks, I would also keep in mind that RAW is meant to be
used in test/debug setup and it was definitely NEVER thought for
production, so any less than optimal solution that penalizes a bit
RAW (while keeping it usable) could be acceptable.

Under these assumptions, I'd say the easiest, quickest, and dirtiest
for sure, approach would be to extend the current channel acquire
helpers to use the semaphore ONLY when RAW is compiled in, while
keeping the current mutexes and their PI capabilities for the
general production case when RAW is disabled at build time.

A better unified solution could come later but it could be not so
trivial under these constraints:

 - be PREEMPT_RT friendly and maintain PI characteristics
 - keep the RAW general API behaviour unchanged
 - share as much as possible of the RAW transmission path with
   the core SCMI stack, so that message injection via RAW debugfs
   entries can be used for exercising the SCMI core message handling
   (not simply the transport)

I'll have a thought about it too, but at the end of the day any
solution we find should be a trade-off between complexity and
functionalities: IOW I dont think we should add complexity to the core
standard non-RAW path just to perfectly fix the RAW non-production path.

Thanks,
Cristian


