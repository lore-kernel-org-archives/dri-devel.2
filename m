Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 964E0606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 08:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GBPcbd0r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC7FC10FFFC;
	Wed,  9 Dec 2026 08:28:38 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 37E1A11203E
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 08:28:33 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58c9aso273706f8f.0
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 00:28:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796804912; x=1797409712; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vCXCe5dLkQYBTUd+NDA05NXKr4iU7IRED80wnsz3ga0=;
 b=GBPcbd0rHUURt4G+kTU6lb9JRdwqi2b+/oXw1MxfMPDwFIoBrHSyNyyzcLqd/P4ZlV
 zFhdKgk4Znc/Dbhig/SiCnWWqnkTd80S+N9o6X/CaG1Dh7dH2bVuJXa6zKhTl4bNJ/3R
 wbp8Zk+wNivxzDc+CS5myMIizp8ibeZVRNK7xfGE1/+go4MuhSYtXtOqhPpUUSZW/vLE
 co1xrBPhJYmRSbSBWQooq7uJrejaXT5jfHh8oY0hhxmqWeS9ieJR9e1AltGsIpaI92LH
 0J0PSTBnc1BJ4ionZTYWRKAGCsXSQVz1KmzcNld5+4ikhPxR+b6Hz6+C6gMf6FzPk0KK
 xWjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796804912; x=1797409712;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vCXCe5dLkQYBTUd+NDA05NXKr4iU7IRED80wnsz3ga0=;
 b=NGADNsu5eP5sE0t3gSiG8BBkCOKKrTohneamgTE+VKlFJh1x4uoSXLGYp0EGOmN0MQ
 hDatsCpLrx2PiALRvw8aSVuirTE1Oi8kAv9Dl58iqgihzT3tq/9M2qedB2RT3CH4ggRv
 PC6HmMEpK/EIeSQEW86Qbes0H1Z7OtPiVSkEow9CmOE/HH7DAZyngRgEY6RkbHBilXbl
 hgvw9403KzBPtfhdn3NFjeTuQ9MO9wOSEYzzhFpdAjucrJ/HFbXeOF9bCXFNc2EvMMtV
 WfPUxYpoYFHk9AFO+LrM6zD568Iy9wwh6UyUN98hIVPyr1mGFOdm88uLWeC7ZKnnuhAO
 tbew==
X-Forwarded-Encrypted: i=1;
 AL+hErGSl9YfVa26by+rdp5nrftSrKIjKNSzHrZzD+PVp68LN4tsRWEc7E9CmR2x/85kbZaxpenPEDE0zIE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/81pwX+PqjyLixKyrqfdXBXn6OIpwLIDOGyB380R6frPQJWkHu
 fV24q2zIHeWsiMdb39o+88T+J+MpftArcAXMG+SgeIL5ZPGXIqPq/VWy0cV1A7pc/zU=
X-Gm-Gg: AZFdTZdROECyd8ZUoEsJwzBoY2bsItMIh3rnCn1NEqodt5MLb3HqWuUxCaOuJl26eit
 by8FKQsGrXQyszC3+DXEHTAdBoUmv/WRJ+d4rNUvfsMWtP4uUu33AlW2oD6rQXxM33jqlvlqoG2
 x4ZRFCvhKw5C4l25CiItIu99qPxc66uQ0Y2pcyFSkd9FZw2x3fK9YYC8gPAWlAMtFwiULBSHDC2
 znkrHW2SK2ivUJ+P6+3laJaHU0Lhus1MPC/7JDOgXrtlBNOgvupyhNbebrliwfD7kDIaaAnhLmJ
 vwXJ6YZlqVpLfVourKLeihQPPjA5yVSp4WJ51Rl0PkaYRSQGgkg2tcRiBDvni6HJrVqoHoZMURo
 Ct7CSCOOB4rj27DhsvBa8to2U82pFieDwffLz4KHK7ass2w6du52j22TXfC2I3ixC9Kzt+VdJgf
 T0HcZp1QRbSREfybyoWOFPIHeIK4z67Lx9hcsqyI8RYvmCE1uN4PoRsKyRe3BrepFvEbNzNxyBX
 L97wXtViPIcsf/xUafy+Mbg2LtkZXJNv5GCUuR4y/+pTzsm3bTfPkwzC0KTQG4vUk53XHikV3YY
 3wn+2hCFi8JmD27R4eK2N5yjFvv9iwsNNZQu5u7isShfT24glFY=
X-Received: by 2002:a05:600c:3489:b0:4bb:d8f0:2088 with SMTP id
 5b1f17b1804b1-4bc0ecc4d19mr35575425e9.4.1796804911512; 
 Wed, 09 Dec 2026 00:28:31 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0ed6441esm20044785e9.0.2026.12.09.00.28.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 00:28:30 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Zinan Zhou <zinan@mieulab.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20260718090710.70534-1-zinan@mieulab.com>
References: <20260718090710.70534-1-zinan@mieulab.com>
Subject: Re: [PATCH] drm/meson: constrain the DW-HDMI regmap range
Message-Id: <179680491056.738493.7254228410067024072.b4-ty@b4>
Date: Wed, 09 Dec 2026 09:28:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Sat, 18 Jul 2026 18:07:10 +0900, Zinan Zhou wrote:
> The DesignWare HDMI regmap declares 0x10000 as its inclusive maximum
> register. A regmap traversal can consequently read one byte past the
> directly mapped G12A 64 KiB resource. It also treats the Meson TOP window
> from offset 0x8000 as DWC registers. On the older indirect interface, the
> address is truncated to 16 bits and aliases register zero.
> 
> Limit the regmap to 0x7e12, the last register defined by the supported
> Synopsys HDMI controller. This also keeps register iteration below the
> Meson TOP register window at offset 0x8000.
> 
> [...]

Thanks, Applied to https://gitlab.freedesktop.org/drm/misc/kernel.git (drm-misc-fixes)

[1/1] drm/meson: constrain the DW-HDMI regmap range
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/8ae1fdeacbe4c5b690e0bd4eba43003bd18f6079

-- 
Neil

