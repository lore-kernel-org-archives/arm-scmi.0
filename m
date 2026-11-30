Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061649;
	b=zwHYyJy74eHtCYKjbr7N4Yh85vTlV3cf8aZploYo4q0FDHHURBKIV6Vz9p5o2XiJSh8x
	 dlRc4IIfaeeQl+vYf3DLht2RAD4mgkSFsdbbslfnGEayPqtyCdeVlpWzivgVylUgA/zfy
	 WvGoN8P6f+ivLLpZg9FvYFwKY45ow9fdARTBnl4sWTNH/2J63ZYYqMBgw+DpfcLcgHirz
	 zDHCrjkbkYU3tgwnp8hZeP6G61bi0rMgPFi5mSBE+iYXUIa4E7Z6Z1fNSbnZG9NXhgE3q
	 ODWAVAc4H3a2j/4esrPXiIbM3x0x8HjEWLmHta7905vh+VHOx5eok7G1x7Mzyk0siDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061649;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2+8MFf+xsryD3eazQd1vm16GakXhJWe4LhMmC8qDdXk=;
	b=Jiln7tyFjdMxMC2y4mGn1Ot2U4yKRwIa6vROv5J+NKAkFG/2dyk5ioBy2tKlhwoeSoXY
	 sbMEF9eLdMcnqxFVeBkuj8e42sbws1rWar86A3GT2lqK6OP4N0B7bYVDYNEMAiWh7KGco
	 xgzERYsljncYlB8rg/sb4rSFtd2UNaSvqMb5OSo+i4RcgebpcTDSBMDT8Uza6pihKw9mh
	 sMvWCRwDgbHtQORPRWjyQkc4lfDAyZq21g1qFMBNW5M+vo8Owwd0VlzdBLL9gACFRzptN
	 Qz3kGXnLdoZGqdnn9ZUbq3Rvpzq5w+wQW284NmRPbpKQvZZQTcLc42uz7yNlVRJNBkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUG9a77r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 749AD606A31C;
	Mon, 30 Nov 2026 18:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUG9a77r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FE321F000C1;
	Mon, 30 Nov 2026 18:00:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796061649;
	bh=2+8MFf+xsryD3eazQd1vm16GakXhJWe4LhMmC8qDdXk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FUG9a77rha8d6cUpuEK2cl6jaHfwSaQlkrVDGCL8m1EfWLYrHIU6UlxaXIHV7z6fE
	 vLMGBHSJzUOBAnsf3fBUIuIIn0MDcTy2NrzRmr82XWwME5Msm/0Sft67H5NE95ps3u
	 7RLRAdqUbV+z+aEqIgm1XS2sjcdNRZY5lIsdnO+k2j3E2ON1yfi/xIl4qu72Pu/au+
	 fjXpQjfLmWa90cL/u8RvRXXJf3n0dqMamgiY6vL+VweVq/kG/Rsei/VFlp6GCDz5kw
	 CJu9lKmYgzMCsOM3qaC1DLQxoFklRkUu8NYf82aampHiTz5myyqkrkYUu4kKFT9E8i
	 9CKPqPmZUe5bg==
From: Sudeep Holla <sudeep.holla@kernel.org>
To: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org,
	Cristian Marussi <cristian.marussi@arm.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	philip.radford@arm.com
Subject: Re: [PATCH 0/2] SCMI protocols fixes and refactor
Date: Mon, 30 Nov 2026 18:00:43 +0000
Message-ID: <179606160947.2082501.5574993799523050415.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261124185111.1022322-1-cristian.marussi@arm.com>
References: <20261124185111.1022322-1-cristian.marussi@arm.com>
X-Mailing-List: arm-scmi@vger.kernel.org
List-Id: <arm-scmi.vger.kernel.org>
List-Post: <mailto:arm-scmi@vger.kernel.org>
List-Help: <mailto:arm-scmi+help@vger.kernel.org>
List-Subscribe: <mailto:arm-scmi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:arm-scmi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:arm-scmi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Tue, 24 Nov 2026 18:51:09 +0000, Cristian Marussi wrote:
> A tiny series addressing a minor protocol initialization issue reported by
> Sashiko (patch 1/2) and a general tiny following refactor around that same
> protocol initialization/fnalization code.
> 
> Note that the refactoring moves around the scmi_protocol_put() calls on the
> failure path of initialization AND on the protocol release code flow: this
> basicall causes the module_put() where needed to be called after the
> protocol devres group release, which is how it should have happened really
> all the time to avoid races at unload time. IOW the logic is a bit changed
> BUT there should NOT be any functional change...at least intended :P
> 
> [...]

Applied to sudeep.holla/linux (for-next/arm_fw/updates), thanks!

[1/2] firmware: arm_scmi: Invoke proper protocol cleanup on failure
      https://git.kernel.org/sudeep.holla/c/8e6f6ac801a0
[2/2] firmware: arm_scmi: Refactor protocol allocation
      https://git.kernel.org/sudeep.holla/c/8f73e0d4c53f
-- 
Regards,
Sudeep

