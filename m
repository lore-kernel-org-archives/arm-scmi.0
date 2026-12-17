Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521801;
	b=tvceR3tApgJFSHjX4cbLtUt68xuBKFambRY28E8MvJRl0nf3VttSHDmyV2kESINPVmgB
	 6BpQ8LRW3Y6O3hIHkHc4ssMhbgmz6eyEYibXOtOw5bDprJ/2wmv69YvrJRPAljgGom1UC
	 6mKPNyWicxV3Bg8umlhcEabP+4cav0cMAMBdfIRCxXm7/BFzn6yzwPRdsk3xZdT/wy3J0
	 QRwafsWvdMCN0oZZ2APFfJAmbj4+EW07iFky4fyTJyRqKPPz6c5r3yEyxAOX4MtBgA5kX
	 +oblJs8auXzZwH8VMSYFZX3LNJ1N/R5+DmhFGQG3v2r0VzWOXmMXeT5q1bQyATQ9btg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521801;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=7EhHRfZBFQVRgVCeVk8jgueGGkQiQ8h9aA8SvcQtIXI=;
	b=iSj3n1c0QZYNvUi32kc4DTsi8EtK+dtt1YoKUEEg/hLohMDpAiXOWxTql7kH8+akaEBh
	 7c8PEIPCsHy/SLqdReLp/60v5HrEv7eVt8gnDZyogPFZQpN4Pacci2NZN5LeO9nzFXEva
	 SHaQeHNscFOPziW73/xcA2HTznPnqEPteksBmv3l9Foo/EZ0IAxpnn5RaQf3ZMzKTAgbv
	 hmerTtj/8dxwhfRc3C3luL7VQIQeWWGq/tx9hzBvHHrRVLQFQAVMxbOzi5cp8eAzY5hxH
	 sobYowKHFbI0oZSUE5OcPStdc3ccoitkCJk4TglLcePYwu7D29u61yYSRgAweJvu30A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VyVOpDFL;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 192E8606A31D;
	Thu, 17 Dec 2026 15:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 192E8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VyVOpDFL
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 96C1B143D;
	Thu, 17 Dec 2026 07:36:37 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0E6FF3F632;
	Thu, 17 Dec 2026 07:36:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797521800; bh=9LYQcfAfp8oJbgtI6jYnTDpovjzw8Y5bzhkh5Lx9ccQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=VyVOpDFLmTMjHtn8H3mGoYJnqORcW8sUbKHxP3IQbhbzRcXp9FMvb4YFlIoSx98Lp
	 MC+PXcP5kKc3GNu7xsPGSSHoaxWiDc4fEDAXOzc388Y7SX8JulccmK5mbBDQfmqgZV
	 w804+DNNSMs9f2aiKsllDbExD8mVdQ8WMGnzZkzg=
Date: Thu, 17 Dec 2026 15:36:35 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: Guanglei Zhu <zhugl3@xiaopeng.com>
Cc: sudeep.holla@arm.com, guozh23@xiaopeng.com, arm-scmi@vger.kernel.org,
	linux-kernel@vger.kernel.org, Liu Chao <liuc63@xiaopeng.com>,
	cristian.marussi@arm.com
Subject: Re: [PATCH] firmware: arm_scmi: reject a clock description without
 rates
Message-ID: <ayQBg28FeQfSitew@pluto>
References: <20261211101643.1859615-1-zhugl3@xiaopeng.com>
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
In-Reply-To: <20261211101643.1859615-1-zhugl3@xiaopeng.com>

On Fri, Dec 11, 2026 at 06:16:43PM +0800, Guanglei Zhu wrote:
> From: Liu Chao <liuc63@xiaopeng.com>
> 
> The supported rates of a clock are collected into an array that is sized
> after the number of rates the firmware reports, and the first entry of
> that array is read as the minimum rate.  A description that reports no
> rate at all leaves an empty allocation, so the driver dereferences the
> zero sized pointer it gets back while looking for the minimum.
> 
> Fail the rate description when no rate was returned.
> 
> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
> ---
>  drivers/firmware/arm_scmi/clock.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> Verified by compiling an x86-64 allmodconfig kernel with this
> change applied (zero warnings).
> Requires an SCMI platform firmware behind a mailbox transport; not exercised at runtime.
> diff --git a/drivers/firmware/arm_scmi/clock.c b/drivers/firmware/arm_scmi/clock.c
> index 0278705d809e..ad9272ae5570 100644
> --- a/drivers/firmware/arm_scmi/clock.c
> +++ b/drivers/firmware/arm_scmi/clock.c
> @@ -622,6 +622,9 @@ scmi_clock_describe_rates_get(const struct scmi_protocol_handle *ph,
>  	if (ret)
>  		return ret;
>  
> +	if (!clkd->tot_rates)
> +		return -EINVAL;
> +

This is sensible but there's more to fix looking at Sashiko reports on
your patch:

https://sashiko.dev/#/patchset/20261211101643.1859615-1-zhugl3%40xiaopeng.com

Thanks,
Cristian
