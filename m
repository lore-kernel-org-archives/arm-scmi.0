Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796295876;
	b=J4SGMzjDxIfU9rE8kDZxt3sbOf1DNaV5Jjgo23GgPMfzOFXyQ8OaY6YGMFEIGUM+4sHC
	 GkS7wuJ7VGHwArNCjlTDoZ0kWLY60bphcgoRwgzlxxzXClKdzzdbWDcXrcr5cbzTqi710
	 79Dd411PvLVK3vUO7+gMiXSsEWgJVLjLyN5tD1TTryKweGLmBafZCbOegMWqiLfWYR8dk
	 vhV1jkGlm1f9wjs0uu2qCyvovcihp01CWwcIOZP60SbLdfeRbrcyjS/CyDJuq8zTt7zU9
	 HtKBI7O/Nm09eBaK8OltEIZJFcp0T7ehVoy71fn7W5pcUnahhVW0Qz4EVTNao/UuIqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295876;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2rjFM9OF7wYPlFmxyEusUgFcfDF+gE2jIz04lLyTkhs=;
	b=kKDDqrAP+sRZuK97SYVbq83NSJb/Dzty1g2bURW2p5MCpKRKHxDS/dQ/2xRHIP+7rVs7
	 311bAl+t6jGP7pRIg4yYTZUO9863w0nLm+WkaR2xVv5QziDOyq/ep5N5g/9VKp0uP07HE
	 NwsHWU2U1CjAHRPMXKwVR8JoG6zT6ysWRaIt/ce4JhysW6oEsxVPDKEO+phe/h+eRH+5N
	 tadlkJZVjZI9yC6knKXlCiqWSc0MmbOk63QB7VaItZuO7Kjds90caeZ7nEQwvSjaWUpRL
	 WIKD6qzvigwwaj2Ilvxur+6X0M8VLzABbzcX2RFOwp4hLDzUE5JkPZjbm7eml1avSIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckcJgSba;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01FA8606A322
	for <arm-scmi@vger.kernel.org>; Thu,  3 Dec 2026 11:04:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckcJgSba
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A50A1F00893;
	Thu,  3 Dec 2026 11:04:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796295875;
	bh=2rjFM9OF7wYPlFmxyEusUgFcfDF+gE2jIz04lLyTkhs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ckcJgSbaH6Q5o8BAyXBJLGYn3L+2tCcuONuTxMQLvvOnQk8jG9NSlLy8dVwRA4ck8
	 PFo9aRaIQmk7OPPQGdDjcDWNar0hrXiFO7mg2lFExwy/qAvi/+1evBoux+w8wqNRmL
	 rSonDx3Vs7MS5grNf2oQsEKphTVCCEBMRYCCzTmn4fcIb6zgkWpMsFRvQ2K3YT9ML7
	 CqMVnBeehElJ1J69E19zvYR61TAgw7o/bUKiCiKvUETORApmNrDzRU6EDzkMVLIxQQ
	 bJX6xr37sFiuhsjuhV9wTmqArHxOeyj/1Vitj9wmAL87PKfsWyuuxzmNU0DqlI+gBC
	 NrOKD3JJUhxJg==
Date: Thu, 3 Dec 2026 11:04:32 +0000
From: Sudeep Holla <sudeep.holla@kernel.org>
To: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	Kevin Hilman <khilman@baylibre.com>
Subject: Re: [PATCH RESEND 1/2] pmdomain: arm_scmi: Skip domains that fail
 initialization
Message-ID: <20261203-rare-exceptional-chipmunk-0d1f11@sudeepholla>
References: <20261109155332.1686594-1-sudeep.holla@kernel.org>
 <20261111-busy-silent-whale-950f5d@sudeepholla>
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
In-Reply-To: <20261111-busy-silent-whale-950f5d@sudeepholla>

On Wed, Nov 11, 2026 at 12:11:06PM +0000, Sudeep Holla wrote:
> On Mon, Nov 09, 2026 at 03:53:31PM +0000, Sudeep Holla wrote:
> > pm_genpd_init() can fail while allocating generic power-domain state.
> > The SCMI driver ignores that error and stores the partially initialized
> > domain in the onecell array. Provider registration then fails because that
> > domain was never added to the global genpd list.
> > 
> > Preserve support for partially available SCMI power domains. Log the
> > failure and leave the corresponding onecell entry NULL so the other
> > initialized domains remain available. Explicitly skip empty slots when
> > unwinding provider registration failures.
> > 
> > Fixes: 898216c97ed2 ("firmware: arm_scmi: add device power domain support using genpd")
> > Signed-off-by: Sudeep Holla <sudeep.holla@kernel.org>
> > ---
> >  drivers/pmdomain/arm/scmi_pm_domain.c | 14 +++++++++++---
> >  1 file changed, 11 insertions(+), 3 deletions(-)
> > 
> > Resending
> > https://lore.kernel.org/all/20260923101608.4180057-1-sudeep.holla@kernel.org/
> > 
> 
> Hi Ulf,
> 
> Gentle ping, not sure if it is landing somewhere else in you mailbox,
> just putting your address in To: now and trying.
> 

Another ping!

-- 
Regards,
Sudeep
