Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A0D7606A31C
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 19:21:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zZW2HU/o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B0EF10E2F2;
	Sun, 29 Nov 2026 19:21:26 +0000 (UTC)
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com
 [209.85.128.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 508E110E2F2
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 19:21:20 +0000 (UTC)
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bb6886d30aso93099365e9.3
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 11:21:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795980078; x=1796584878; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:from:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Cox7J9km8kemSpQ2cxOl2UrM7/j3fPuTDh7TXhNY2e0=;
 b=zZW2HU/oJaW3shdT3F2H2jBYeixV15e5RcKMejlaYV5aLASE68Je9Fax6YVUhI24QW
 JL6k9xuWdfI3JZ7OZ2SvhmdSeLf2bazv68XSml3Q4S94GpdYSVLfj/OgYbc9h9HA0fOl
 ctjC+H1kq7dna41DRSxir9akYmdze42YM4T7OuAK+QkVU4OUWR+mPVm7nREib95k1pa0
 ryEvX2XFDhVTvQO2LeEiMvI2bNKLR9szhgZCXVo4KxXuWA9es1fSy0bWgerszq4RDeJ+
 nSR2MhqyxqJ0qAXsHIQ6aIp1ufE3lM55NddbkD+BPn5qEvEXawNUdWnNQEbYI6MZgRTz
 IZ+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795980078; x=1796584878;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:from:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Cox7J9km8kemSpQ2cxOl2UrM7/j3fPuTDh7TXhNY2e0=;
 b=nuf9zWU56dEDSZvgo8f+MzcjPM5jdUQ2WBkL4XO3VeKNpxMYN6NCbNXNUli9zOT7XS
 8t83K3OVy1Xb0El04o7izPjOTrC+gsJaApHZbWmWErwWkUzJVT7215VlV4HYv9ko/I3L
 36kdo0YARtH/X30EjRs4EToXMUnqtyD3atr4jq/GHHFc2pP7SEiKmFW+6lyO1/eF+DWA
 owjO/dJ2gSQjsgbNIol8P+THiXO3rOFULfrOdxdFZZM0+9isYN0JglpzbWlPRWpMW3Jj
 s44nkIPbOrVgcIqWZEOU7/o1NlSZaGN1K1fqwFM6x9nP1QAKGCrSgwrNQaXVv0DX2alZ
 uJdQ==
X-Gm-Message-State: APuU4Z/n/5LXGq0IpskRY3iN8cJ2Mwii3NSj1VMrm3FmD59j4DPuQkXu
 bi07taVCpp8zkRv25VJfJsZrpjjIB88onc7vvd5ZYcxZodY/WjImnWPa
X-Gm-Gg: AZFdTZfx7WofRoLy3Hhglz94Qj6u+bsZaBREJOYDxCS7CT0IxBnJEPVPa1tdnc292fi
 wt7kD0ybVfM1VMYugeWHmYXkRmaKGSkNL2H7neK+26E36DXoZ7p/e0TTsR3b6UvkPadXIJKPVcw
 sAvfyelBTTYjQLyyTB9ahvoIlEKtrdq9Z7oA2VyVvEVAA8asu78nwpQAMg7YaKlDC4B5Q3gH0AD
 qGv98shYTMf3dPdwymV43tVeMYFwaTcmxjwi83wnxL8ZMJVuNosBknBOM6bsDL3mYZl82MqKYC/
 oNtuQ3B0J84gnCM7z+h+icQNiQMMbUqRkuuD9yPgutNaa/RsehhwjBe2MgxM5JC6Nup6R5TvEQ5
 o8okcL93dMp95Og7owamm8j25yumIyhRRltKuJICsCRmx84Y5WVDSEPelXM5WU0w4Urg7GwkWY6
 K0xkckM48h0pBzIHamQl7YjdTDFlOWEBzK4xvDe2Q++62x2inNOKOlERCkcsgXEXjUh5cQKH/LG
 P13/rQioEmSzmN2WcnZKdgAgbtNZVRMAOiwSjBl1Iw5TBMBXYeHmebL8l4iwEX1Mi8wDNTJ8TGf
 P3DH+xoPHZ8ul3h+dnCDgaxxDsp4v4ErC0YDTmw=
X-Received: by 2002:a05:600c:5306:b0:4b7:6aac:7406 with SMTP id
 5b1f17b1804b1-4bb887ca0bamr567822865e9.3.1795980078429; 
 Sun, 29 Nov 2026 11:21:18 -0800 (PST)
Received: from [10.56.169.198] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8538b3a7sm973923235e9.3.2026.11.29.11.21.12
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 29 Nov 2026 11:21:17 -0800 (PST)
Message-ID: <82c3b95b-9600-4b09-94bd-d938669eb5c8@gmail.com>
Date: Sun, 29 Nov 2026 20:21:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/7] drm/vkms: complete the plane color pipeline
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Alex Hung <alex.hung@amd.com>,
 Robert Mader <robert.mader@collabora.com>,
 Harry Wentland <harry.wentland@amd.com>, Simon Ser <contact@emersion.fr>,
 Daniel Stone <daniels@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261128-colorop-v2-0-6e76c66cf1eb@gmail.com>
Content-Language: en-US
In-Reply-To: <20261128-colorop-v2-0-6e76c66cf1eb@gmail.com>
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
X-Spam-Status: No, score=-4.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Louis!

>I am a bit suprised, Harry worked on some tests:
https://>lists.freedesktop.org/archives/igt-dev/2024-August/077102.html
>
>I don't have a computer on hand to check if it is merged or not, but
>you can dig on lore to find relevant tests.

You are right! They landed as 69e9df7c8 on 2025-11-27, after our pinned
IGT version (129d5b10, 2025-07-04).

I tried kms_colorop from IGT master (c9e2cc311) on vkms with this series
(a1164a19aa41), and everything looks lovely: 30 passed, 0 failed, and 59
expected skips.

Thanks for the pointer! :)
