Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391227;
	b=rPeJ1TdgzCRD0SwH5XfOiisVcMTAmcvLh4XAEhnqOPBROtXK6heYvPu2RvVuzKOJA5wL
	 ZncTfjp8zOvs2iHqmaCV3yecOYQPAtHYUWd3EymIqI5UZuH9SU/VODc0Z8sJ8jdeHhVry
	 uwLxfxzbXODunPNm6INo2FJueMZMFgJk5J9VzkC705L5tp82xNI8T6YLA8fVdDIEZxn7P
	 GCOSrf0nviIbHhM99d9wzG8LShkCYAMbMhQlmSNs2A49tDwAXCFr9IUGNBVWY2zrBNWKd
	 /pUudLSmomeBkPB6yWXTOQ1w8CYs4mzJNqW0xX5M5BTE6oO4OOxm47d8ygfVhKayBFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391227;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=I1N/s+Xt+Q4PkVPRK+bhNf/juJwizsMWP4pUYLaaj8U=;
	b=MHfzijDZHB7+NtAxCsYOFAejzNYbrAkAUXITLvQIMb9sc2sW02PYGP/XilX15XhoCYqB
	 GSJ0PAMSiRHA2xXDdNld265wlumuEeUM+Z9Y9aDWlay1f5/kleHe4swoTFux5eFa1pxa5
	 jTb9gGx1w8kw+FIYky6PeNSlxrwHRgHfLn2Qef3NqHXSp+BOUwB4wRZHjnk4JYccRRT28
	 Lsl3lYNrCVmaE6cWUO/0To9O9JmdXVXgIzvmRJLC8vhfUlbymliTvpx3q9H+6JpxZJipF
	 MAIeI29lw4Z2eKWCa0Fyydm/0o8Zm8mmCtTq9quAwjmeCe6pMn4UNeZ+246/eoW+8xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=TD8LBtnT;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91EBD606A334;
	Fri,  4 Dec 2026 13:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91EBD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=TD8LBtnT
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1A70014BF;
	Fri,  4 Dec 2026 05:33:43 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 158A93F632;
	Fri,  4 Dec 2026 05:33:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796391225; bh=0dNSCW3mwJMSPxs0EY6EbwjXAHhzUSuh5DdYeacGwYI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=TD8LBtnTORuErp9eMjpFrLeHiRMJC+vcYq2KEwbtkCO4A80X59aYxmhnORRLHCepA
	 U3k2XNwxSRhcNpqr98a1aBOtnawJZGwTNhb7fhpYmJnnH81gt6rK+78J6qpcBVFEVF
	 rHYcNmmpBaQfUY3cQN/ui2CCs0mFK3Rg2CSf85zc=
Date: Fri, 4 Dec 2026 13:33:40 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: Philip Radford <philip.radford@arm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org, sudeep.holla@arm.com,
	cristian.marussi@arm.com, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v1 1/1] firmware: arm_scmi: Lock powercap state updates
Message-ID: <axLBNKMFdiF8j7UZ@pluto>
References: <20261204111428.1004885-1-philip.radford@arm.com>
 <20261204111428.1004885-2-philip.radford@arm.com>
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
In-Reply-To: <20261204111428.1004885-2-philip.radford@arm.com>

On Fri, Dec 04, 2026 at 11:14:28AM +0000, Philip Radford wrote:
> Add a per-domain mutex to prevent concurrent limit and enable writes
> leaving the cached state out of sync during CAP_SET operations.
> 

Hi Philip,

> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-1d52cced-b877-4a25-a7eb-fa3de15745f9
> Fixes: 758cd5fc13b2 ("firmware: arm_scmi: Add Powercap protocol enable support")
> Signed-off-by: Philip Radford <philip.radford@arm.com>
> ---
>  drivers/firmware/arm_scmi/powercap.c | 37 +++++++++++++++++++++++++---
>  1 file changed, 33 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/firmware/arm_scmi/powercap.c b/drivers/firmware/arm_scmi/powercap.c
> index e6dd18c6a154..144e6435869a 100644
> --- a/drivers/firmware/arm_scmi/powercap.c
> +++ b/drivers/firmware/arm_scmi/powercap.c
> @@ -10,6 +10,7 @@
>  #include <linux/bitfield.h>
>  #include <linux/io.h>
>  #include <linux/module.h>
> +#include <linux/mutex.h>
>  #include <linux/scmi_protocol.h>
>  
>  #include <trace/events/scmi.h>
> @@ -111,6 +112,8 @@ struct scmi_powercap_meas_changed_notify_payld {
>  };
>  
>  struct scmi_powercap_state {
> +	/* Lock protects enabled and last_pcap while changing a domain power cap */
> +	struct mutex lock;
>  	bool enabled;
>  	u32 last_pcap;
>  	bool meas_notif_enabled;
> @@ -444,6 +447,7 @@ static int scmi_powercap_cap_set(const struct scmi_protocol_handle *ph,
>  				 bool ignore_dresp)
>  {
>  	struct powercap_info *pi = ph->get_priv(ph);
> +	int ret;
>  
>  	/*
>  	 * Disallow zero as a possible explicitly requested powercap:
> @@ -457,10 +461,18 @@ static int scmi_powercap_cap_set(const struct scmi_protocol_handle *ph,
>  		if (!scmi_powercap_dom_info_get(ph, domain_id))
>  			return -EINVAL;
>  
> +		mutex_lock(&pi->states[domain_id].lock);
> +
>  		if (!pi->states[domain_id].enabled) {
>  			pi->states[domain_id].last_pcap = power_cap;
> -			return 0;
> +			ret = 0;

Use cleanup handlers all over this series and it should be much more clean.

Just this.

Thanks,
Cristian
