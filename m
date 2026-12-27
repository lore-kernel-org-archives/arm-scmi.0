Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798403230;
	b=QwIqjutXqg5sCfuqp2FM6NcilC2YhI9V/AWONHJfXka6dnCAw91tPRdnisXdBafRfZGa
	 G094lFQ+iShzzuIHPlbN+Thvj9w7lcw74rde9P8sZD9QgU6tMzqGxGaElsrxUnC1foiAC
	 AOOZGLR2ppETeAronOZNAV5zybhzRIud15SrZXNgT8/JYOT0EAElsOGl6EGDFnrwpnYRY
	 e5XLix7EUiJC2M/g4r9EhCOcYO0ThQnt6D+91qvlgEGrW5X0ZADQK4q9yI+fJ6s244qEc
	 B6YR5ByzMH7Rk4nafXELuUCWy4tx39WikCAbIGPnQCMZ5pOlObKEoIpQqwI4gWXm2LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798403230;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ide6YPwsPMrScDrLMPAspCGbSoni/MaIwLD9sqP/g0g=;
	b=H9pMXGuQdycVJ9Us7M54gfAjFTn+7RptWnQmZUpSqzOCO8Rv3jTpO9ruyD+3K+EF0N81
	 VBIU2DDnxGVjBZT5X8u67lLLsAdWcBZqTPKh3bYDQVcbbu/OAjjgIM9CA6deDTLN9dQzB
	 txOUCYSUa0RlXpfioVWuj0X60qAk7hxADTyClE0M0tw3+CzJ8UxaWlmAU5jt6oHjSDvqJ
	 CSARGymNeHeazGoxbzaC7RlTnEMcYDSrgjB25Aqr5nfXkt7MbxR8T1CLiNV/jRxj2dF50
	 XSOyAZ5Z1YAlVSNllBFPCEtawqwvTEBayE1ZnvotcbiYiOHQ68GmlQ+Ozjv4OLcqkCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=eeyNjAob;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 81A85606A31A;
	Sun, 27 Dec 2026 20:27:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81A85606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=eeyNjAob
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B12EC497;
	Sun, 27 Dec 2026 12:27:05 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id DF7D93F85F;
	Sun, 27 Dec 2026 12:27:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798403228; bh=ykKnyFaElfDYCUj36fzBnOo0baMZyR2+EGxuvxdI1y0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=eeyNjAobmwy25y+1cJtgrYfQO4w0EXUCbPQ+XbtP8P4eCH1LIjoQyUYT9TDq/awWj
	 nNPh4ynL4kVOrNQFrGThvbks4nAv4OYJrqqUbr+YfG3ZXk+vopR/7sLNZX0K/L5Qdm
	 4KW9ZrI2mVMq9iMIEwvjQc2NWqQEq1+bMcoPP51U=
Date: Sun, 27 Dec 2026 20:26:59 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org
Cc: sudeep.holla@kernel.org, philip.radford@arm.com,
	Cristian Marussi <cristian.marussi@arm.com>,
	Liu Weibin <liuwb@xiaopeng.com>
Subject: Re: [PATCH] firmware: arm_scmi: Check reported parent IDs are
 plausible
Message-ID: <azF0k-lkyOXhGPaF@pluto>
References: <20261222141844.1440799-1-cristian.marussi@arm.com>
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
In-Reply-To: <20261222141844.1440799-1-cristian.marussi@arm.com>

On Tue, Dec 22, 2026 at 02:18:44PM +0000, Cristian Marussi wrote:
> Add a check to verify that the reported parent IDs are within the set
> of plausible clock IDs indexes.
> 
> Fixes: 77bbfe607b1d3 ("firmware: arm_scmi: Add support for clock parents")
> Reported-by: Liu Weibin <liuwb@xiaopeng.com>
> Signed-off-by: Cristian Marussi <cristian.marussi@arm.com>
> ---
> Based on sudeep/for-next/arm_fw/updates [1]:
> 
> 	commit 26bb8934b09e ("firmware: arm: scmi: Skip ACPI protocols absent from _DSD")
> 
> [1]: https://git.kernel.org/pub/scm/linux/kernel/git/sudeep.holla/linux.git/log/?h=for-next/arm_fw/updates

Reworked this one to avoid the failure instead.

> ---
>  drivers/firmware/arm/scmi/clock.c | 11 +++++++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/firmware/arm/scmi/clock.c b/drivers/firmware/arm/scmi/clock.c
> index fdeb3aa32981..7f1dd56a34bb 100644
> --- a/drivers/firmware/arm/scmi/clock.c
> +++ b/drivers/firmware/arm/scmi/clock.c
> @@ -238,6 +238,7 @@ scmi_clock_protocol_attributes_get(const struct scmi_protocol_handle *ph,
>  }
>  
>  struct scmi_clk_ipriv {
> +	struct clock_info *cinfo;
>  	struct device *dev;
>  	struct scmi_clock_desc *clkd;
>  };
> @@ -290,10 +291,15 @@ static int iter_clk_possible_parents_process_response(const struct scmi_protocol
>  						      void *priv)
>  {
>  	const struct scmi_msg_resp_clock_possible_parents *r = response;
> +	u32 parent = le32_to_cpu(r->possible_parents[st->loop_idx]);
>  	struct scmi_clk_ipriv *p = priv;
>  
> -	p->clkd->info.parents[st->desc_index + st->loop_idx] =
> -		le32_to_cpu(r->possible_parents[st->loop_idx]);
> +	if (parent >= p->cinfo->num_clocks) {
> +		dev_err(p->dev, "Discovered out of range parent with ID %u\n", parent);
> +		return -EPROTO;

Will just log the anomaly and return success skipping the anomalous
parent.

I will include this in an upcoming series extending a bit the quirk
framework and adding a bun ch of quirks.

Thanks,
Cristian

