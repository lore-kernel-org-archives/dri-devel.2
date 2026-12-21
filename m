Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B429D6095133
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:29:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=qQwrIAYF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1BEFB10F89B;
	Mon, 21 Dec 2026 17:29:54 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 555B810F8A0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 17:29:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797874185;
 bh=7FOPNAqFWLO9abrJWSb3g+s+duvWklH5IY0+dgGs4ts=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=qQwrIAYF7AsNfFH9ZItaip6asgIJe2eEMVfTNVeqUhkE0IMFZFWmn6DjRAfO1vt8F
 Z/dJyKfq8vcgs5wUJuu65x3VpWm22cf2eK8o6jaLRdts1zQH/ww5FGCGAWViV3ud0T
 LlYPkPRw0shifEBEJxY99Kk/hDfhWisrJrjuFOYiOiSpB/KbMLSbGfbjNd7rRp3khP
 T8pykWzq3Sa9S1AHCslkH2U1bwZKBGKcy9SvqT+ZM7hOHkmkSqBsS3rv3j09xe9L/r
 APT+Z1LleJoCg1xDNV2JmgXJsO8f3qsoQDuNYuGE5qvODCJz3kre7seU3AwXwu0evo
 XCvvh93p+hK4A==
Received: from [100.64.0.241] (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 3744A17E0311;
 Mon, 21 Dec 2026 18:29:45 +0100 (CET)
Message-ID: <e1d59162-0f6f-41b7-8d83-b828e4ef5e6c@collabora.com>
Date: Mon, 21 Dec 2026 19:29:44 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] drm/display: hdmi-state-helper: Reject scrambled
 rates without sink SCDC
To: Alexey Charkov <alchark@flipper.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261221-hdmi-scdc-max-rate-v1-0-d0c2a13cb690@flipper.net>
 <20261221-hdmi-scdc-max-rate-v1-1-d0c2a13cb690@flipper.net>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <20261221-hdmi-scdc-max-rate-v1-1-d0c2a13cb690@flipper.net>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 12:50 PM, Alexey Charkov wrote:
> Above 340MHz the TMDS link must be scrambled, and the sink is told to
> expect that over SCDC. Some sinks advertise a Max_TMDS_Character_Rate
> above 340MHz in their HF-VSDB while leaving SCDC_Present clear, e.g. the
> Acer V277U, which claims 600MHz. Such a rate then passes the atomic
> check, and only drm_connector_hdmi_enable_scrambling() notices the sink
> doesn't advertise scrambling, failing with -EINVAL at enable time. The
> source carries on unscrambled and the sink shows a black screen: on the
> V277U this hits its preferred 2560x1440@75Hz mode at 10 bpc (371MHz).
> 
> Treat rates above 340MHz as too high for sinks without SCDC scrambling,
> so that mode validation prunes them and the output format selection
> falls back to a lower bpc that fits.
> 
> Fixes: 23eef7a1c5f3 ("drm/display: hdmi-state-helper: Set HDMI scrambling requirement")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/all/20260901193938.547E11F000E9@smtp.kernel.org/
> Signed-off-by: Alexey Charkov <alchark@flipper.net>

Reviewed-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
