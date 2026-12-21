Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 104E9609B08C
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=n8Wz0tb2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7BE4D10F8A5;
	Mon, 21 Dec 2026 17:31:40 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F3F7310F8AC
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 17:31:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797874293;
 bh=cFYVJn8zSNhkrkltzlY41hiLO49vkWceanrafBzJGhg=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=n8Wz0tb2YPcAcZJ9otpiRj+vxdPm/9kXSydA7lIbOOhm/3vVn6EEgfcd0uSmRYCDR
 vrhg9svq4fwiBlXWiv6BvRxnV7RK1W9rVoyPxx5QKU6JBz/Fl79Jv/AYvAFMWPIMYw
 fR2H0ZE93KlwS+FW704/XUhX7LHNUJn0u1HChTUs2P9fKRIom8ZHpRLqjJ7PiYw/Yp
 YvRps0orJdPmrjDR5JfoRpqkWjXiRdlEDpaYM0bakC3lrUjUg4pSby6GQtCbmFm07I
 y6vs1MEMHVfQC6eMQqjw9mltp0irtLaSAN7niO3gtb34XoRk+jKkwC5uF/Ll9uIcTy
 3Wnr277BTY4EA==
Received: from [100.64.0.241] (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 6EA5F17E0311;
 Mon, 21 Dec 2026 18:31:33 +0100 (CET)
Message-ID: <aef9ed7e-aa61-420b-9764-4bf79192d5dd@collabora.com>
Date: Mon, 21 Dec 2026 19:31:32 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] drm/tests: hdmi: Cover sinks advertising high TMDS
 rates without SCDC
To: Alexey Charkov <alchark@flipper.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261221-hdmi-scdc-max-rate-v1-0-d0c2a13cb690@flipper.net>
 <20261221-hdmi-scdc-max-rate-v1-3-d0c2a13cb690@flipper.net>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <20261221-hdmi-scdc-max-rate-v1-3-d0c2a13cb690@flipper.net>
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
> A sink can claim a Max_TMDS_Character_Rate above 340MHz without SCDC,
> and thus without the scrambling such rates need. Check that mode
> validation drops the modes that need such rates even at 8 bpc, and that
> the atomic check falls back to a bpc that keeps the rate at or below
> 340MHz.
> 
> Signed-off-by: Alexey Charkov <alchark@flipper.net>

Reviewed-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
