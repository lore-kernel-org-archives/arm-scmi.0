Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984711;
	b=GU/+/2LMHcTnR+HYa+kHc72OKVnRX4V11nWql/KxiLk2Oe7tnzfAFKsBRbFGukSIxTBc
	 SoxwPLl5Ug0T5GP9iGIN1dlFlHmxY8RmEHf0OdCc7mKkd/3kCaVEaIiOPLDJY+0TOcoyk
	 CU7Q1glhhBCt1nTxYVicEouGKXOTXwWlWP1+HryQ2kzcHjhGUK9Dr542rifdD/1DfN8JY
	 5nl0BNG0uKovS7v55hg+4QdArqzvSS2T1WNTJ6ADA7dYN1+usVrlVbt9SPsTIPrhLfX4W
	 bpfN6HqF98xgbGgSPCu+aYld5TetCUfN9dvVeP4Ll8a5Alm80FBqZscRkdKagHyKkvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984711;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vd2P5TMXNWGhLlv04Jz3xmepXRRmGHheot1N19MbCc4=;
	b=GLxStKoPHkQpimBQsx17Khtf1iS47EG+tN0Xz5K/GYpMJ9zOHzw8AWwbVrgrt5BERSse
	 p4n+LgWPQkBpX+vqdw7Gf9MZFQq+N8jQeZWVs3yd2l7tWtYzfjaG0nO2Stx7fCK9eWOf8
	 yTmWKuTjM2eIGnH6l9X5yovNVW/bRroSmDK8KwwdZQhYFLGxA5Th61JgLFwmy8J3Dgmcj
	 1tTOqlDD7x99hwVEoA0YuCETtNfjwl0E9m+CMTCHI+PO3pVjdqi41ptKYaMBuJd8v0qJo
	 Wc2pjL/TKlspSdjY7eqitdjsccBDUOq7ehqN6u47P3mZIA+t53gY5FFN+R53G7qRN2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WAI3WOYj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD21E606A31A;
	Fri, 11 Dec 2026 10:25:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WAI3WOYj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 808A01F0092B;
	Fri, 11 Dec 2026 10:25:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796984711;
	bh=vd2P5TMXNWGhLlv04Jz3xmepXRRmGHheot1N19MbCc4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WAI3WOYjSM8GRi7IfRdXMw5rXsOKZaESz3OLAiKwA3b7gcNK1NhWTRqe8Hh029Rfb
	 uvJ4OnKZ8Qk9S//gT/b7azjujeKf9cvlGJKIlY85RfTjWeJ5MA85lEt9xYn1IjrJ4V
	 fWISRgQi2U0FuHJW+ohRgp/h6aBkItbjf3DTvbMcANLfEzcEFwh7rf7d6DjXVtzej3
	 yfC34FVhRSzFb3AwMImhAxO0vlpG/ls2hwoKDG64Oy5/LvX7kjAKufvAd5RGCe8xcW
	 Q5KyEmOkd7jzRttGqtdvwSpFDzkpcbcQfAJFglZO2DfgvxGFgpC2tw4A0If0QqSrBR
	 F8Yf3WM0HvPWg==
Date: Fri, 11 Dec 2026 10:25:06 +0000
From: Sudeep Holla <sudeep.holla@kernel.org>
To: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Cc: cristian.marussi@arm.com, james.morse@arm.com, ben.horgan@arm.com,
	Sudeep Holla <sudeep.holla@kernel.org>, andre.przywara@arm.com,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	reinette.chatre@intel.com, fenghuay@nvidia.com,
	arm-scmi@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
	yin.li@oss.qualcomm.com
Subject: Re: [RFC PATCH 3/4] firmware: arm_scmi: Add SCMI protocol support
 for MPAM-Fb
Message-ID: <20261211-grumpy-lush-moose-4bca68@sudeepholla>
References: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
 <20261210113420.128-4-huang.yiwei@oss.qualcomm.com>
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
In-Reply-To: <20261210113420.128-4-huang.yiwei@oss.qualcomm.com>

On Thu, Dec 10, 2026 at 07:34:18PM +0800, Huang Yiwei wrote:
> From: James Morse <james.morse@arm.com>
> 
> The Arm MPAM Firmware-backed (Fb) Profile describes an SCMI based
> protocol to access "Memory System Components" (MSCs) in a "Memory System
> Resource Partitioning And Monitoring" (MPAM) enabled system.
> 
> Add SCMI protocol support for MPAM-Fb MSCs. Implement the
> MPAM_MSC_READ and MPAM_MSC_WRITE commands used by the MPAM driver to
> access MSC registers through the SCMI channel. Only version 1.x of the
> protocol is supported, as the message layout is only defined for that
> version. The version advertised by the platform is checked, as the core
> falls back to the version supported by the driver when it can't
> negotiate a version with a platform advertising a newer one.
> 

While MPAM protocol is reserved in SCMI spec, it is still not part of the
official SCMI spec, so why does the code belong here.

It may duplicate the code as ACPI PCC support for MPAM may already have
all the code you need except the mailbox API switching that may be needed.

I really prefer this code stays along with PCC support as MPAM Fb support
as a whole.

-- 
Regards,
Sudeep
