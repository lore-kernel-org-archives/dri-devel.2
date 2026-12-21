Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83749606A33D
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:02:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ZEkNGhJK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E7F8E10E3BF;
	Mon, 21 Dec 2026 18:02:41 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E594510E3BF
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 18:02:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797876154;
 bh=DJs8Tbvj6r6Z9sE6CgxTVQ8cqcKIeUhNIGJcTu1gNFc=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=ZEkNGhJKIdwhxjkNRNhtV4DhHu/O2a9EWrpC0Vt6cACIWMU2Ubzyl4WmM5UxavrwZ
 zCz5Qs9TqvePD7ubCDzosRRyhBua2OMzcvieEdU7wX72qiqyiq3ZRC9NDmhHr3a1Kg
 dB4kgUjoqDtKzDeRwrxBTMmQWnt1fyM+IC1SoseRruqws0/LtbfWDDI1w2mcc3vIFi
 /ClNx5DkJUBftdTc2xq++roBzpyrhhT64E8Z+3/EyuS7KF80ebq5jPAcyG+w+jH5l2
 9ePxTAnwNG18E0ef9iwX7GB9wi7+hrwXGFduMiExNWCtgtPaIOWwTuO3G4omV0F1nl
 71LHVHNy9f6Hw==
Received: from [100.64.0.241] (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 3F89017E0DBE;
 Mon, 21 Dec 2026 19:02:34 +0100 (CET)
Message-ID: <80fe498d-36fc-46a2-b99a-f31a3ae6867c@collabora.com>
Date: Mon, 21 Dec 2026 20:02:33 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/edid: Add a quirk for sinks with SCDC but no
 SCDC_Present
To: Alexey Charkov <alchark@flipper.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Jani Nikula <jani.nikula@linux.intel.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261221-edid-acer-v277u-scdc-v1-1-63b6c2a0ac48@flipper.net>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <20261221-edid-acer-v277u-scdc-v1-1-63b6c2a0ac48@flipper.net>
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

On 12/21/26 3:22 PM, Alexey Charkov wrote:
> The Acer V277U claims a Max_TMDS_Character_Rate of 600MHz in its HDMI
> Forum VSDB but leaves SCDC_Present clear, which bars the source from
> scrambling and caps the link at 340MHz. Its preferred 2560x1440@75Hz
> mode then fits only at 8 bpc.
> 
> The monitor does implement SCDC. With SCDC_Present set through an EDID
> override, 2560x1440@75Hz came up at 10 bpc (371MHz), scrambled at a
> 1/40 clock ratio, with the sink reporting the scrambled stream detected,
> all three channels locked, no character errors, and a stable picture.
> 
> Add a quirk that treats SCDC as present, and apply it to the V277U.
> 
> Signed-off-by: Alexey Charkov <alchark@flipper.net>

Reviewed-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
