Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520687;
	b=volcCNl6KqFB0/RtLIXN/PzJxXeBtcZa6Y/mTq6emLH3pFwmSvIn3tlr7z4YM/A4xqf6
	 YMagJKphGOQZjoRNGNKBQQk47fzOT8YB89yK5qICf4QzIAOlYhfuxFSzAbOVQU+H6kQlB
	 zuD6yKkwKTUuXHl2X2SUqDAl269vKwWi7cRpXk8DCFxqJ5pBBSHtOdcBsI9wrbmpWTjbR
	 a0F/2Pdk5NHTxR8LMOv9PZriWdt6Y2GKY4rJgHpOVOTNAhIBlE/nbebCcNfcS4uVWglkE
	 bQ1RvOlJi5NKrKM7CJVsCpkSWDC3eE46FbdYlh9QX3SZy9w5eF4u1qbqYr4JQxUFpig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520687;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=l00XvfpGT9JYOMunv+u5YVnDVHzolfyS98iclH2cXtQ=;
	b=kesCxzZ82ju+tGficNesQzi1BW+9IDFkMNN1tuLa0rjZ5FXfDfk/Cf7DHVaZS/GcCEOY
	 fdFRZYI32GDJyGY1shN841VxRCH3d+P7cSdYz7NNgP2tHOuxzzATzCDqphMflapgiYnwX
	 9/2GDLUSc82bPKqEtaX5wx7C5Ebq9J084DGY6iiNrY9O0D36PhR3gO8VYEdnHIHgfkgVn
	 52+XQpDi7b4D6QyD95A6DlQP0PNHFnyvbYKmufzgmlpIuuVv3tUQlUVBW/YHCnN81xHwW
	 EI/xNLbP07wrtPoNt5Au3LFXDCv0cWOSWF7bVVrHNsKPI0qL+eSwBZbgPguqyA9f50g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Jd8gGZDr;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 48B55606A32C;
	Thu, 17 Dec 2026 15:18:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48B55606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Jd8gGZDr
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 374151476;
	Thu, 17 Dec 2026 07:18:04 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 947CD3F632;
	Thu, 17 Dec 2026 07:18:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797520686; bh=3W5B2brNsOG3Z58h89hMKn55XUje151VRUdvOhP4vbw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Jd8gGZDrC8LcnRubKHLiMkHhIC5xfOKzKn3Q9lkywQafU3QsHlE+54/hJDrXecFFs
	 LmERJDGM7wrUcmQrJ+jWBINc8izrfKlJTqLMgO1UGlhlObvSe+S/iKWlVrQGjDMD5r
	 EETDiXPSJ5NJOjKM53luP52Mhhb5RHg7zLWqm+vs=
Date: Thu, 17 Dec 2026 15:17:55 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: Guanglei Zhu <zhugl3@xiaopeng.com>
Cc: sudeep.holla@arm.com, guozh23@xiaopeng.com, arm-scmi@vger.kernel.org,
	linux-kernel@vger.kernel.org, Liu Chao <liuc63@xiaopeng.com>,
	cristian.marussi@arm.com
Subject: Re: [PATCH] firmware: arm_scmi: check the number of update intervals
 of a sensor
Message-ID: <ayP9I9U3Ea17O1nw@pluto>
References: <20261211101642.1859582-1-zhugl3@xiaopeng.com>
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
In-Reply-To: <20261211101642.1859582-1-zhugl3@xiaopeng.com>

On Fri, Dec 11, 2026 at 06:16:42PM +0800, Guanglei Zhu wrote:
> From: Liu Chao <liuc63@xiaopeng.com>
> 
> The reply to the update intervals request carries a count of the
> intervals it holds, and the driver walks that many entries of the reply
> to fill the interval array of the sensor.  The count is taken from the
> reply itself and is only limited by the number of intervals the sensor
> announced, not by the length of the reply, so a reply with a count larger
> than its payload makes the driver read past the data that came back.

Hi,

> 
> Reject replies whose interval count does not fit into their payload.
> 
> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
> ---
>  drivers/firmware/arm_scmi/sensors.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> Verified by compiling an x86-64 allmodconfig kernel with this
> change applied (zero warnings).
> Requires an SCMI platform firmware behind a mailbox transport; not exercised at runtime.
> diff --git a/drivers/firmware/arm_scmi/sensors.c b/drivers/firmware/arm_scmi/sensors.c
> index b14bb1146356..df61d63215d6 100644
> --- a/drivers/firmware/arm_scmi/sensors.c
> +++ b/drivers/firmware/arm_scmi/sensors.c
> @@ -299,6 +299,18 @@ static int iter_intervals_update_state(struct scmi_iterator_state *st,
>  	st->num_returned = NUM_INTERVALS_RETURNED(flags);
>  	st->num_remaining = NUM_INTERVALS_REMAINING(flags);
>  
> +	/*
> +	 * The number of intervals is used to walk the reply, so it has
> +	 * to be covered by the length of the reply itself.
> +	 */
> +	if (st->rx_len < sizeof(*r) ||

This check is late here since you already accessed r->num_interval_flags in
the NUM_INTERVALS_* calls, BUT it is also unneeded really after this recent
commit (queud for v7.5 I think):

	b1c9f9dc3527 firmware: arm: scmi: Harden iterators state parsing

If you want you can re-post this as a fix for older kernels only BUT it
this first check has to happen before the NUM_INTERVALS_RETURNED/REMAINING calls.

> +	    st->num_returned >
> +			(st->rx_len - sizeof(*r)) / sizeof(r->intervals[0])) {

This second one is fine and needed but I'd express it in a more clear way as:

	if (st->rx_len < (sizeof(*r) + sizeof(r->intervals[0]) * st->num_returned))
                return -EINVAL;

and this is needed for old AND current kernels. (but I would be tempted
to move it into the core SCMI iterators too...)

Thanks,
Cristian
