Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A88FD606A332
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 17:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7lXFJiS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E292D10EBF7;
	Sat, 19 Dec 2026 17:51:19 +0000 (UTC)
Received: from mail-wr2-f11.google.com (mail-wr2-f11.google.com
 [74.125.225.75])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D14A10EBF7
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 17:51:13 +0000 (UTC)
Received: by mail-wr2-f11.google.com with SMTP id
 ffacd0b85a97d-4ef58c0a9c0so92113f8f.0
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 09:51:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797702672; x=1798307472; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=dTl4BhmcuoGrZ3IkwwyDk67hpRi3iCoxGcKBoTFMb6Y=;
 b=l7lXFJiSJPcGOVr4HZZ8KVFZBF+ykF1i2tuv2cpBdrl8qFR4eRev7TuOr/rlxsDnaB
 5s18lwLlaOfDo5nk3aOOkQ8M0P1x60QeIi1OJME8eVmmx/clVfCk965TdLyL6TltWJUe
 B4Cg1LxoFL0+gVWSqnjeqCw4VdECnBH8A8OSDhWpBNMT5guTFTIdetnc9z8DsQn1P+LZ
 u3ueJOJalCf92v7BN0BLgeTOWs4Mh1QVmHteabIxKTCqvazX+kIs4C2K+NaFgTJVsGoh
 2z08Mv6DX3MEmLzBpYcw6F8pYrUUAyz8BdkYPSHB60pXQjIZfPN2nXmmzAWzSTloZzoF
 BD4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797702672; x=1798307472;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dTl4BhmcuoGrZ3IkwwyDk67hpRi3iCoxGcKBoTFMb6Y=;
 b=uRIb+xIrjy73GEOe43cteKerwfLSV7I3GPk/FCSF4XkUz40OxP7cbqRYLDmIVse6wL
 OopnVAskWa/dcI8AYkosfM9XHN+taih312B+i+djvGEOqtKb3euWuLwX4qHXjxyu15ht
 ChLdH6s+bQCJ7GfDrLxxp6u8VguWHITgS7Pf0fGDfKldwBBdZa/Ge/Z62dk1OQ9Ea0ow
 a1W5M3s5vsO1fsfqfO1i32Z8P85N2koBY2Lh3tICBWk3VE38EwZVfWvJ5olhtJ/z3f3u
 1u+bu5r1aMLyzQxdG9Ok2+cTcFSm7WbvOFobaRbnCjLOgdciIVYx8AMsPkRC6bFzOWr9
 e55A==
X-Forwarded-Encrypted: i=1;
 AL+hErEHZft+64qaEqAK/7I5yEiGXMjJ8cCzDGjcO9PKFzbhi0G9VRSL4N5t/RJW9izLWuLIAZlhpmaU6qI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE3P9TvHWXdVkFYXhyS97WPZdNBvywLmL52ChF2MJMYORb5tosR
 xXwj7x4X/ZcwRXeTjceY6sIKual+MOSPLUnTWx8p2oOzpcMEwSjI7Jm5
X-Gm-Gg: AZFdTZf99WgtHQfrJ3ZiRyv5OUQqwUpQFDLuSV0ItfBILVWh/kyjg4XpamveqvRIOQR
 mF9CsyoNGWl0wECrWGrAoNKEYBzYpIzLjK6nH8bEBFDORw2qPovPNJQqjznXv4Jj270cSwgbElD
 KbxhuoVBoY7BzLiJt6d86A2RMscmsHx5E+cga9qO+mExEAta21W+7j3l0jBMge6Mg5jFabfob9b
 Kk+/R43X1NJVSOiYIzCSORn8c3qEbNd2cBCpQZMY3bmqig0hV0qfQCldxbq8Vf9TMAf7pRu+gIs
 VZsekCONVY8ZkxUL1E4ULeXrQyaKqMYSxp8UioJ57d89FFAjQP5JQJrdkKiYWHHVIL3US7QHf7D
 /pxn7IVOaGTVzVQTMbqD4AbxCjdOFoL6Pu1mnzQWQbYss/I6lqtGWe0QcLCyW+rdTGoo6a+mJ3C
 Yf0NZ0v2qUeK4ayvZWQsMZ/7RCL7tjSg63Ij2mY6WqRPzVvVlQcSsMu1ZFbV88lsT6YHoUuvX70
 X6UgAHS71xI9XyTtREn766YaquwV6ak85faz6/gVOyK/fDNjglvYaONgxRpIt7SUhGp0wDcxof0
 MIDqWfu36P9Cohw2fm32bkq682boEHyKg9n6CaJqYU6Q4aOzPe/niQY7yQ==
X-Received: by 2002:a05:600c:470a:b0:4bc:3081:996 with SMTP id
 5b1f17b1804b1-4bdb28b5c14mr39403105e9.25.1797702671736; 
 Sat, 19 Dec 2026 09:51:11 -0800 (PST)
Received: from [192.168.1.11] ([31.94.22.200])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2f95dcsm84637525e9.7.2026.12.19.09.51.10
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 19 Dec 2026 09:51:11 -0800 (PST)
Message-ID: <b8af5c86-09e4-4d00-a48d-2955922d13a8@gmail.com>
Date: Sat, 19 Dec 2026 17:51:09 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/3] drm/amd: Enable 2x1 tiled display support on Apple
 Intel Retina iMacs (S3 resume leaves the secondary tile unlatched)
To: Garrett Mesmer <dev@garrettmesmer.com>, alexander.deucher@amd.com
Cc: airlied@gmail.com, amd-gfx@lists.freedesktop.org,
 christian.koenig@amd.com, dri-devel@lists.freedesktop.org,
 harry.wentland@amd.com, linux-kernel@vger.kernel.org,
 mario.limonciello@amd.com, simona@ffwll.ch, siqueira@igalia.com,
 sunpeng.li@amd.com
References: <20261214001317.461407-1-dev@garrettmesmer.com>
 <20261216031021.444381-1-dev@garrettmesmer.com>
Content-Language: en-US
From: Richard Lane <richardlanedev@gmail.com>
In-Reply-To: <20261216031021.444381-1-dev@garrettmesmer.com>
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
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Garrett,

I couldn't reproduce your S3 resume problem in Ubuntu (auto-suspend, confirmed
[deep] sleep) on an Apple iMac 17,1 (same as yours except with a M395x GPU).
I don't think this is due to the DCE 6/DCE 10 difference. I think you are
triggering suspend from the terminal as when I use
echo mem | sudo tee /sys/power/state to suspend I can reproduce your problem.
However the normal user behaviour of allowing Ubuntu to automatically suspend,
or selecting suspend from Quick Settings brings up both tiles correctly on wake.

I think your patch should be considered as a follow up to support desktops
/compositors that don't DPMS-off monitors before suspend. Also as you note,
currently there aren't any desktops other than Gnome that support tiled
displays. 

Richard

On 16/12/2026 03:10, Garrett Mesmer wrote:
> Hi Richard and Alex,
> 
> Following up on my report, I have now tested on mainline. The S3 resume
> problem reproduces on mainline without my change, and goes away with it.
> 
> I built on the latest mainline commit at the time of writing (0c96cc29d540
> (7.4.0-rc7)) plus v5 1/3-3/3, which applied without conflicts. Kernel
> config taken from Ubuntu 26.04's.
> 
> Without my change, the first S3 resume left the panel stretched. 0x4F1
> reads 0 on the root link and the secondary's AUX does not answer. 12x
> "dpcd_set_link_settings ... failed" plus "enabling link 1 failed: 15". This
> matches what I saw on 7.0.0-48.
> 
> With the change from my previous mail, the issue is resolved.
> 
> Thanks,
> Garrett

