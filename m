Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417427;
	b=LrZzwBM0thIkQ8u/h5qF9ppiHQLuiz3avZYz2LB14zHhimGn136zUfBHdmFPzhworwBn
	 8aI1N3nnp7xOlFHCszul0C6ukOjZz+U5oCtHvm3vKWkilUQwZfDl8BEZZYF0AC0Hcuue6
	 WbTQi2xp+RWQdkInKGI5QpKuEeQrt5W0M65wjdJvTjHgr6rEV7S27mm3sCvS7qa96TcgC
	 aLtOZBqr0bC/1nEv6dJq7gGvr5cfRAdcHIKitxtePbWO8JBW9+q3PHpPGI5kFJMrXT2L0
	 Ow1TU2a4VBDnbEUNMo+y11NGXvbg3nmzL+rJR5r8WENdEPHgK7+MVwXtKs2OOQKqn6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417427;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=L3qkJllZdVOGQrJIbH5aP3xl8XvJtCmzCOkdSAdBp6w=;
	b=ZJO7ed9noz+29P9YRYKLSU735vuY0Hh/uNxbw7xrJOIW8Gp5gOz4KjUmFfefiR7Y4xgI
	 wjkDNOZdITzX1ROQ6Jg0r1yu75lL1DMhKsMBJD8VeUyM/CWtMOyR+4Cb0OFe+v/lKhltA
	 G5XjUMrruhY2P6V3SHRMxWG05r4sORZC96zu6mn1bEHpbYz6x/CBBTuY5er5RlwlnhY0e
	 cDeChR2jCnbZkTSW8WCsHojfq+ZQ9Vk46M6GYThuKbYbs8CpfqwyL6fvti0KRt0IfQzjV
	 YAEBgNbQ6mtQn1QpR5SyaTxrlUTFN6CYOok7sUPIXFv8M6FKwtBVUnGOjASaVFEky1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=sgnAbUco;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C12D606A31F;
	Wed, 16 Dec 2026 10:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C12D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=sgnAbUco
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B4ED5143D;
	Wed, 16 Dec 2026 02:37:03 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 241BB3F628;
	Wed, 16 Dec 2026 02:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797417426; bh=yijBdOW57MToOdLghjNpHq+4NLoFo8FCT0quNhbi03U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=sgnAbUcoGJDqCeGb9/xg36yksT29KUuhXS2TO0sNmpexcUOEdaj/sNdOiSZ8OYEFa
	 FeU78+IUnYITyptZiXSb3E1658eDcDWtFIL+7aZiSAUbWBknIju1uTvAgjmSWMECnG
	 cZibXpx7wPFzQYhOGFF2lJKMoE/TZHw2k/dV/sdY=
Date: Wed, 16 Dec 2026 10:36:54 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Cristian Marussi <cristian.marussi@arm.com>,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org, sudeep.holla@kernel.org,
	philip.radford@arm.com, tanure@linux.com
Subject: Re: [RFC PATCH v2] firmware: arm_scmi: quirk: Allow CLOCK_ATTRIBUTES
 with missing latency
Message-ID: <ayJpubixCgRua4qx@pluto>
References: <20261129193702.3730319-1-cristian.marussi@arm.com>
 <CAMuHMdXhDwE+SA6g5PLpb_CJT=g_0vLPiYGES0TZcMGTqnCkeQ@mail.gmail.com>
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
In-Reply-To: <CAMuHMdXhDwE+SA6g5PLpb_CJT=g_0vLPiYGES0TZcMGTqnCkeQ@mail.gmail.com>

On Tue, Dec 15, 2026 at 02:32:59PM +0100, Geert Uytterhoeven wrote:
> Hi Cristian,
> 
> On Sun, 29 Nov 2026 at 20:38, Cristian Marussi <cristian.marussi@arm.com> wrote:
> > Allow for out-of-spec CLOCK_ATTRIBUTES replies with missing latency field.
> >
> > Reported-by: Lucas Tanure <tanure@linux.com>
> > Closes: https://lore.kernel.org/arm-scmi/CAJX_Q+21a1UVE1CCXEGQc4-pdgu_fu32ohxspg5h=Sw7zPdKdQ@mail.gmail.com/
> > Signed-off-by: Cristian Marussi <cristian.marussi@arm.com>
> 
> Thanks for your patch, which is now commit 37032253839ac81f ("firmware:
> arm: scmi: quirk: Allow CLOCK_ATTRIBUTES with missing latency")
> in scmi/for-linux-next.
> 
> > --- a/drivers/firmware/arm/scmi/quirks.c
> > +++ b/drivers/firmware/arm/scmi/quirks.c
> > @@ -172,6 +172,7 @@ struct scmi_quirk {
> >  /* Global Quirks Definitions */
> >  DEFINE_SCMI_QUIRK(clock_rates_triplet_out_of_spec, NULL, NULL, NULL);
> >  DEFINE_SCMI_QUIRK(perf_level_get_fc_force, "Qualcomm", NULL, "0x20000-");
> > +DEFINE_SCMI_QUIRK(clock_attributes_latency_missing, "AMLOGIC", NULL, "0x0");
> >
> >  /*
> >   * Quirks Pointers Array
> > @@ -182,6 +183,7 @@ DEFINE_SCMI_QUIRK(perf_level_get_fc_force, "Qualcomm", NULL, "0x20000-");
> >  static struct scmi_quirk *scmi_quirks_table[] = {
> >         __DECLARE_SCMI_QUIRK_ENTRY(clock_rates_triplet_out_of_spec),
> >         __DECLARE_SCMI_QUIRK_ENTRY(perf_level_get_fc_force),
> > +       __DECLARE_SCMI_QUIRK_ENTRY(clock_attributes_latency_missing),
> >         NULL
> >  };
> >
> > diff --git a/drivers/firmware/arm/scmi/quirks.h b/drivers/firmware/arm/scmi/quirks.h
> > index d8ba60b95652..11b57ffb2d4d 100644
> > --- a/drivers/firmware/arm/scmi/quirks.h
> > +++ b/drivers/firmware/arm/scmi/quirks.h
> > @@ -48,5 +48,6 @@ static inline void scmi_quirks_enable(struct device *dev, const char *vend,
> >  /* Quirk delarations */
> >  DECLARE_SCMI_QUIRK(clock_rates_triplet_out_of_spec);
> >  DECLARE_SCMI_QUIRK(perf_level_get_fc_force);
> > +DECLARE_SCMI_QUIRK(clock_attributes_latency_missing);
> >
> >  #endif /* _SCMI_QUIRKS_H */
> 
> Is there any sorting policy w.r.t. adding new entries?
> E.g. imposing alphabetical sort order can avoid the typical conflicts
> arising from always appending at the end.

That is a good point and would have been a nice review feedback to have :D,
but now I think we will fix this ordering style when the next quirk will come in...

Thanks,
Cristian
