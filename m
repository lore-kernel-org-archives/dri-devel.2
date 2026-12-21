Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2FBA6098AEC
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=db3Mh/Z+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 54C0910F89E;
	Mon, 21 Dec 2026 17:30:49 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 27F7710F89E
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 17:30:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797874241;
 bh=YCLcYC5U7wEWH0aoabh2xthRDbkrH99At6UVRiZLntM=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=db3Mh/Z+p38MYvsziPmYznTKvjHvzOeunqTdxLgCAmbS76nbs/ChR6zIp78JU2Dqa
 fhzsWyK6Ai6ebcX0Sc0daSlYI84RjOh6juiz4oeBmrEtxLut2tqIpgrGhSEvxCzA4N
 OSh8TyzchnHtVqTt2k6byYssRK+OCKjkEEGmUjmJWvfKEWLt882ivyaGvmcFBlvjR4
 gGVdjX4IOIYAb7Bcr/yVXNDWSRm4E9uUQ6mseBCqy2Y2wbCUFzXWTFp8innevrIrRg
 UR5igcvAUvaOzc8eTJMyKLDLuGNrGPWXzJzHsHjOvG7tbOocPsk7ggJlJHkd9fpxoO
 2R+JEaVa5Yl2A==
Received: from [100.64.0.241] (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange x25519) (No client certificate requested)
 (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 948DF17E0311;
 Mon, 21 Dec 2026 18:30:41 +0100 (CET)
Message-ID: <f57c3016-0487-4fb5-bb14-fc1a2939930c@collabora.com>
Date: Mon, 21 Dec 2026 19:30:41 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] drm/tests: edid: Add an EDID with 600MHz TMDS but no
 SCDC
To: Alexey Charkov <alchark@flipper.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261221-hdmi-scdc-max-rate-v1-0-d0c2a13cb690@flipper.net>
 <20261221-hdmi-scdc-max-rate-v1-2-d0c2a13cb690@flipper.net>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <20261221-hdmi-scdc-max-rate-v1-2-d0c2a13cb690@flipper.net>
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
> Some sinks advertise a Max_TMDS_Character_Rate above 340MHz in their
> HDMI Forum VSDB while leaving SCDC_Present clear, so a source may not
> set up the scrambling such rates require. Add an EDID with the VSDBs and
> preferred mode of one of them, the Acer V277U, plus a 3840x2160@60Hz
> mode, so the HDMI state helper tests can check that such rates are never
> selected.
> 
> Its preferred 2560x1440@75Hz mode fits below 340MHz only at 8 bpc, so
> the atomic check has to fall back from 10 bpc, and the 3840x2160@60Hz
> mode needs 594MHz at any bpc, so mode validation has to drop it.
> 
> Signed-off-by: Alexey Charkov <alchark@flipper.net>

Reviewed-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
