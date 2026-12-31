Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53CE7606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 17:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=VKYp1wKC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6DABB10E19D;
	Thu, 31 Dec 2026 17:56:58 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1412410E3D8
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 17:56:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1798739810;
 bh=b42GmCH/1UuUEbxb7OEojYkCrXPKwihPNjO0pSwFpWQ=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=VKYp1wKCdbXZjb7+AInO6I3UOu4XcEKuHOnGxUCDNbONRIIyO/6JrFHvEYGErQgnW
 2I54bxNsB6UWNsKY+UBt83G8Ldiixm0EisJdbPrLBW6VaBcUVH82tQ8qrtvqBboYYj
 B5SIK+cwiwlGnSJVjfF9/Nm95+lFsYPb0x6AI05lhQZfc/8Zu1yRxa6VW/GBn9XKv+
 nr1RamTU5JaGBN2jTxAySGhp7z9vWUDUlnj9JxlZ1FGSjGA5iQ5Go55fxU19szrY8Y
 +07aI7cOOq7N/4x9x7gjDAY6jy6OlzUG7FTEHFGNlgADqAeIxMve1tifGMNK+gThvw
 Aqc0hqrtl1+SA==
Received: from [100.64.0.241] (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id A485C17E085C;
 Thu, 31 Dec 2026 18:56:49 +0100 (CET)
Message-ID: <8140d5e8-28d6-406e-809e-160be1a53875@collabora.com>
Date: Thu, 31 Dec 2026 19:56:49 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 06/27] drm/display: hdmi-state-helper: Support HDMI 2.1
 FRL mode validation
To: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
Cc: Helge Deller <deller@gmx.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Sandy Huang <hjc@rock-chips.com>,
 Heiko Stuebner <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,
 kernel@collabora.com, linux-fbdev@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
 <20261223-hdmi21-frl-v1-6-ec4c74878c2e@collabora.com>
 <20261226080445.59967-1-pavone.lawyer@gmail.com>
 <c8fa0d43-fdb1-4745-bf2f-952105a427ae@collabora.com>
 <286C38F7-281F-4A74-99E5-ADC93542B73C@gmail.com>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <286C38F7-281F-4A74-99E5-ADC93542B73C@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/31/26 7:29 PM, Francesco Saverio Pavone wrote:
> You're right, I missed that path. If the committed state has scrambling or
> FRL, the reconnect already does the modeset, so my hunk isn't needed for the
> case I described. The only gap I still see is a mode that runs on TMDS at 340
> MHz or less, without scrambling. drm_connector_hdmi_sync_scdc() returns early
> there. > If the new sink supports FRL and its max TMDS clock is below that
> rate, the next commit with the same mode switches the config to FRL without a
> modeset. This is again from reading the code, and I don't know of a display
> like that, so it probably belongs with your theoretical cases.

Yeah, that sink would essentially advertise support for HDMI 2.1, but not for
HDMI 2.0.

> I can test the next version on my ROCK 5B+ with an LG C1.

Thanks!
 
> Happy new year!

Happy new year!

Cristian
