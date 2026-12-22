Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 153D4606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 07:55:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8wZ//1k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7269510E30B;
	Tue, 22 Dec 2026 07:54:59 +0000 (UTC)
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com
 [209.85.221.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6A38F10E30B
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 07:54:53 +0000 (UTC)
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4ed488691d9so264374f8f.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 23:54:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797926092; x=1798530892; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=pe2jDn/KqnC0MOlP+zVbcXaCQ71BjevmdgOH3HcezzY=;
 b=p8wZ//1km3KjR/RRcQvIo1Hnx0yykSwjCrbutpb1lSGvbKXJ51EhGuofJjQ+X6lJj4
 Rbtc51PYsKL7gQPDvEgdM774NcDmMItSGBTp9C4hITlZfBtZOnR6qXmQ7F1Cude0BOCk
 IvK4UwGx9xxim9qJwyUtT7Pt3LRSymJ11wbdDHaqOnWp2lXzTLIOpaYXEDDD9+gzWTW0
 UPiX5GFwWjUDO2ZTMAy8cujp37h1eufQbFaZZlyK6V3VpNuHyv3PWJVayxhYxGOhLigB
 Ctpu4zXERZdtAJBHlh1U3bsCt50wnlXJ/1pCv/hAtxcRY0nPWiCjr/ZqVwdfxvILIoe2
 o/9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797926092; x=1798530892;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pe2jDn/KqnC0MOlP+zVbcXaCQ71BjevmdgOH3HcezzY=;
 b=ryqZXn0+8hKj/w+Dzu+bjpGIE2eIrMSEi/I6TkHcMJ7lG11+5SaR8Dl2RDSPszY3M3
 AEX0sgJmyXLr4spCD//AVALMCPXvA9uO08hk2lpp3fC5hdwp15M9QDtf1sQTYCpkKVLa
 UU6dTy/+AYWejOLUdg0JTr0js4m+f/wKdJsh1q8k2awrnLDYqpB83GK2091eZkfp+FU4
 2/EcAb1BuFDqBNqKpVo0hz/9gTAsE6GzZrhxqe6+i3niYY86E37gm7VU04VZbyCsuGCn
 hCMvTCmEoDFQzFqwzDk32tTtkihxti2g/sopeylyY1pSE/wWYhknxROQqj3G46YaZIGs
 +9eQ==
X-Gm-Message-State: AB4q+uHbE88/TBXGfTtDnyXqit/i0e71VUZWpOQq0m4fvx5FLv3c4N8Q
 E8jRoO/d6BGGbBaZjkVC5FTCcjmIMB6OEkHoEcTtbjuSWceiLwUN3SJz
X-Gm-Gg: AZFdTZdploIa0CLLpJX41t4hcLRmPX7SV0Qqn9SOxhAbWmLUmX0qa9nPt/ZDqTMel7B
 b4AwA6ss9jvjtiq+xDMBVLuuFsrJgIZdlWqbZ5mW01PEx6KCyMmArsRVjJB8uIm9Gr6paYgso5B
 Fo/dFLaFwtIE2NnQwvKhQIpeMJ1OmYzGfmftKEpP7oL3StnBI2lFbhTZmt5zdUFHjQvkDERluRQ
 v7m8dSG5wP29AEgTtrRbPBGYf5LNS6uwEq8AgWOx4YGk3QhB0Ah1fKvDELqSAHBu26E/x8vS1y8
 8sbCkpTbZ3ZUFXi0ylVKivA4q6b/BNXAd72y4XySMnJK89tMg3EJeYyn7oC2rtfRtFFiPdVMJdc
 jzSVTJm7zlIhH72zr3rbybxkyt1KB9i4KSK5IaYun3Vcc1lWO6DOh47FY03dG3VpD7ucOIBG59f
 AtfVGf0cbdlPgbo07+RA+67uMKIfGD/JlgACMrmqBZcISCRSlvXHT6SxspfaJNDC8UznY/hS7Cy
 WYJDii1ajspKDzNR9BOJ7Imj2PfZGmKZ3iqxUMp4kGSGZ//w+2nIjh8hEsliwEERtyw+Wmi6/0i
 54K/GXIQYyeERBwRtJ1Hj+/99+gBBnUDHWtl5dU/6lO9j9AGnbDa9QffwhCcfQmN4jPuFCAlj92
 S7ZrJ
X-Received: by 2002:a05:6000:4519:20b0:4ef:f2c6:e426 with SMTP id
 ffacd0b85a97d-4f00dbf955amr1234287f8f.50.1797926090844; 
 Mon, 21 Dec 2026 23:54:50 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4effa57fd65sm3273131f8f.45.2026.12.21.23.54.46
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 23:54:50 -0800 (PST)
Message-ID: <e8293b2e-f0c1-4f6e-8784-c2d7140e5609@gmail.com>
Date: Tue, 22 Dec 2026 08:54:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/5] drm/vkms: Add KUnit tests for packed RGB format
 conversions
To: ssaha2000@gmail.com, Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261221-rgb565-test-v2-0-f6826e52c6f8@gmail.com>
Content-Language: en-US
From: Oarora Etimis <oaroraetimis@gmail.com>
In-Reply-To: <20261221-rgb565-test-v2-0-f6826e52c6f8@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sidharth,

On 12/21/26 10:53 PM, Sidharth Saha via B4 Relay wrote:
> This series adds KUnit tests for the packed RGB pixel format conversions
> touched by Matheus's series "drm/vkms: support more formats and fix
> RGB565 regression", now in drm-misc-next as 13d8b253a899..9d3951739d71.
> 
> The RGB565 writeback rounding restored by 13d8b253a899 ("drm/vkms: make
> argb_u16_to_RGB565 round resulting values") was lost once before in a
> refactor. These tests are meant to keep it, and the new RGB332, BGR233
> and BGR565 conversions, from regressing.
> 
> Each test is table-driven, with expected values computed by hand. All
> cases pass on drm-misc-next, and the vkms KUnit suite builds and passes
> after each patch.
> 
> An AI assistant (Claude Code) helped prepare v2: rebasing, resolving
> the resulting conflicts, checking the Sashiko findings and drafting
> this cover letter.
> 
> Signed-off-by: Sidharth Saha <ssaha2000@gmail.com>
> ---
> Changes in v2:
> - Rebase onto drm-misc-next now that Matheus's series is merged, and
>   drop the dependency on it.
> - Fix the Signed-off-by address, which was a GitHub noreply address.
> - Patch 1: keep the {} terminator in vkms_format_test_cases[], so
>   patches 1-4 no longer read past the end of the array (Sashiko).
> - Patch 3: drop the duplicate argb_u16_to_RGB565() and
>   argb_u16_to_BGR565() prototypes in vkms_formats.h (Sashiko).
> - Link to v1: https://patch.msgid.link/20261116-rgb565-test-v1-0-27f49c1aa694@gmail.com
> 
> ---
> Sidharth Saha (5):
>       drm/vkms: Add KUnit test for RGB565 writeback conversion
>       drm/vkms: Add KUnit test for BGR565 writeback conversion
>       drm/vkms: Add KUnit tests for RGB332 and BGR233 read conversion
>       drm/vkms: Add KUnit tests for RGB332 and BGR233 writeback conversion
>       drm/vkms: Add KUnit tests for RGB565 and BGR565 read conversion
> 
>  drivers/gpu/drm/vkms/tests/vkms_format_test.c | 202 ++++++++++++++++++++++++++
>  drivers/gpu/drm/vkms/vkms_formats.c           |  24 ++-
>  drivers/gpu/drm/vkms/vkms_formats.h           |   8 +
>  3 files changed, 226 insertions(+), 8 deletions(-)
> ---
> base-commit: 1223ebe9604b2eca5d8f56c15a239b03ae332a83
> change-id: 20261116-rgb565-test-3d8f9c3c9b3e
> 
> Best regards,
> --  
> Sidharth Saha <ssaha2000@gmail.com>

A lot of the test code for color formats is highly reusable. If every
format gets its own separate test function, vkms will pile up like a
mountain pretty fast.

The real point is the shape: when several formats differ only by which
converter they call, the test function doesn't need to be copied per
format. This series is a good example — 8 near-identical test functions
on top of 4 case tables, where the RGB/BGR pairs already share their
tables and only the functions are duplicated.

Put the converter pointer in the parameter row and the format name in
the case description (like "RGB565/red-only"), and one test function per
signature covers the whole family: u8 read, __le16 read, and write
(expected bytes and width in the row). A new format then costs one table
row instead of another function — that's the reusable shape worth keeping.

Just a little tip for you: if one line of code does the job, don't spend
two sentences on it. AI can get the feature working, but figuring out
what's actually unnecessary to keep the code clean is on you. And vkms
probably has plenty of similar spots — feel free to tidy those up too if
you're interested.

Thanks,
Oarora


