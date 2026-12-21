Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FAAB606A330
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 16:39:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Zai+nblo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ECD7210F770;
	Mon, 21 Dec 2026 16:39:03 +0000 (UTC)
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com
 [213.167.242.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 298A110E8F1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 16:38:57 +0000 (UTC)
Received: from killaraus.ideasonboard.com (81-175-209-152.bb.dnainternet.fi
 [81.175.209.152])
 by perceval.ideasonboard.com (Postfix) with ESMTPSA id 6DA582C6;
 Mon, 21 Dec 2026 17:36:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
 s=mail; t=1797870962;
 bh=q9wkIZt6Iaa0jGhIF3QdAoC3DQ8sf7opF5H6k7V/aVo=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=Zai+nbloKF+s3GzTfDejbDFnTnho2r4jXm16MCgWtBD/8bWazXIFUYW3cbvyWYKtP
 Tyrcg0Qfi+it3v7oxzPdpSncNDNTYUPeNZAc4MogpCM4M4rsp171gvHa0wAkL+YZPS
 o5dZ21AqLT6+NQ7O9OYhh1+AdANH/+I72oXyd9h8=
Date: Mon, 21 Dec 2026 18:38:54 +0200
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Yifei Gao <gyf161023@gmail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org
Subject: Re: [PATCH 0/2] drm/bridge: dw-hdmi: Fix two races on shared state
Message-ID: <20261221163854.GA1865320@killaraus.ideasonboard.com>
References: <20261221011924.20107-1-gyf161023@gmail.com>
 <20261221162721.14808-1-gyf161023@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261221162721.14808-1-gyf161023@gmail.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 04:27:20PM +0000, Yifei Gao wrote:
> Please do not apply this series. I submitted it without sufficient testing.

Quite obviously, as the patches state "Compile-tested only".

> Sorry for the noise.

Apologies not accepted. Wasting maintainers and reviewers time is just
plain rude. I have added your e-mail address to my ignore-list, and I
encourage other maintainers to do the same.

-- 
Regards,

Laurent Pinchart
