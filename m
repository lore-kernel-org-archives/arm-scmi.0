Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382879;
	b=mU9axGYtSBj1oafcceJrWUOXORJKqRZ5hc4Y+KXamr2//Joo4kTI1Pl41qcR7IRAgTqE
	 a8oGoBth3dAwo7xK6PRrIAvrQEeSd9Vmb4n8/za3+HCtXk0cegnmsJYjQbZPwSkg8rPy5
	 idTEliwXA0B1vgrWcBWBHP3ojIiMWHGDBpsCbt2WuJeQ7zsOZ/ssJD/JGL6mjHy0W3i7J
	 YGCOTSbNj2jhFHdHhLtRcOvFP9ZLAxUpoqCk1LV9aIWdn3CWpuQEr09BL4AuDhvUBsqV5
	 UIIa94T87F5kRiuKv8DBUmJJZQx6LY+uqysBXxu75dfotcRE/8Be3uHyDqE7f4Qaj0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382879;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=EKV3Kpf6iULjD5eKvc7PLHqige3kykaCC4zyfOqxrK8=;
	b=mqsp0oKv7legtGbNJhVtWmAX7ybWwQkJBH8fo9NkM40L1vIhSmJo8ewMAZqlxTINbEoV
	 hAQinAlWjD8XeVupUEyKaBo1G5+yO9BUr2RknmdpA4JaPRJzeFgWzb/IwbAPtbPrQL6Lh
	 m5r28DRKO8+ZT40qmy9Ft/nBL5kO99wr9THY5N7dBxQvbBV7BdF3vR15HhE7a5Lolyxse
	 xtTZB9gB4zLbGYlUbYVKQhnLAMYc6rkt2n9Gdkbc0+9qA0iUoMWATzLMHs3EFVrOjgaUp
	 OPQp+jC6G367BPBmvGkW37vFxrEYFby2hJk7zuJEndgw/6KdH3hYsHHevOMhg8IUcjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=DKHWk2GC;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 88115606A680;
	Fri,  4 Dec 2026 11:14:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88115606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=DKHWk2GC
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EBD5914BF;
	Fri,  4 Dec 2026 03:14:35 -0800 (PST)
Received: from e121740.manchester.arm.com (e121740.arm.com [10.33.8.69])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D37DC3F632;
	Fri,  4 Dec 2026 03:14:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796382878; bh=6NPxN7MSh9Qh4AFvcw8Tdv1RH3LX3Sim/lHtPBjFrPE=;
	h=From:To:Cc:Subject:Date:From;
	b=DKHWk2GCzIvGjj+oQP3ZOPAg0p8A5YFhXugRO3L9/xLp09mDMYBZ8jP0THGFZQ+XN
	 v/YGucZmbFA2gpHhQjQ3r96fcXlcMs/8794zbxeiM411yITiA1wvfjDxrU4i5B8XcP
	 sddCIpPeJ3gXHIV5/wPVVy/0xjo6Q3TKmEvs3Lh0=
From: Philip Radford <philip.radford@arm.com>
To: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org
Cc: sudeep.holla@arm.com,
	cristian.marussi@arm.com,
	Philip Radford <philip.radford@arm.com>
Subject: [PATCH v1 0/1] firmware: arm_scmi: Lock powercap state updates
Date: Fri,  4 Dec 2026 11:14:27 +0000
Message-Id: <20261204111428.1004885-1-philip.radford@arm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: arm-scmi@vger.kernel.org
List-Id: <arm-scmi.vger.kernel.org>
List-Post: <mailto:arm-scmi@vger.kernel.org>
List-Help: <mailto:arm-scmi+help@vger.kernel.org>
List-Subscribe: <mailto:arm-scmi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:arm-scmi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:arm-scmi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

This patch addresses an SCMI powercap bug reported by Sashiko.

Concurrent sysfs writes could lead to conflicting cached values in a
powercap domain, specifically the enabled and last_pcap values. This patch
adds a mutex lock to avoid this from happening.

Based on v7.4-rc5 and tested on an emulated setup.

Regards,
Phil

Philip Radford (1):
  firmware: arm_scmi: Lock powercap state updates

 drivers/firmware/arm_scmi/powercap.c | 37 +++++++++++++++++++++++++---
 1 file changed, 33 insertions(+), 4 deletions(-)

--
2.34.1

