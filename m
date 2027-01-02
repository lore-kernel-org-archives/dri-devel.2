Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6737F606A683
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 01:10:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=lP5HrIiB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9C85110EB69;
	Sat,  2 Jan 2027 01:10:53 +0000 (UTC)
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com
 [209.85.216.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DD82E10EB69
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 01:10:47 +0000 (UTC)
Received: by mail-pj1-f41.google.com with SMTP id
 98e67ed59e1d1-3bb73499772so5889000a91.0
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 17:10:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=furiosa.ai; s=google; t=1798852247; x=1799457047; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FC2JtehnwD7AHs8RA+KFA4b30R6l25Hk7AtJSgqs38o=;
 b=lP5HrIiBtl8Y5Q/FQxPxr1RUZulbuNVnRZsZr26AkzF743H484861iK9uJEQfFoLRZ
 zoVGUJ7q6zZPzFHd8A/KshsVVt4047YgvnESY7Ot9mGoNsPsy3HdqRwk6gnTxfUuF0t0
 ZaVNT902BTWAi6SQMJa7BukOPk24QQG9y/hBs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798852247; x=1799457047;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FC2JtehnwD7AHs8RA+KFA4b30R6l25Hk7AtJSgqs38o=;
 b=mjshXBg4e6xN/spW52lrEBvnvPPKvqceigQ6Pl1KkqVr5nODtTCSSox0aOUc/jv8rC
 RVv/FMcbySDeAagl1nI8I/BmXTu+sHNm8rOvgPq1P0O3DIUnsZtw099ezvZWGiGrZtok
 kDszBEGcLodjmqNOS99wSTjqot0p2orUHFFhkt9xj0hvFtKnBzvzQyQs5GmeU51N0Tss
 vR2E9gEy6INqCzMuZwdFOMdC91kF3F4qbIKl0UPy0Nfnl42cyHTPcdfAE3HoATanshGh
 HgZNM1m/9XImCc9TFBTpYYFRz8uBfkdJrbMS5CyMJ4osmbBrIxQ3biu4nSf4dozxaZcx
 OUOg==
X-Forwarded-Encrypted: i=1;
 AL+hErH2ev129q3+uV8QVBGFmbpP4dx3m2Fwd8Q3h92XBWiaxi9J66R4lhl4y3LmSbVMGDYIKIC+eMwsGws=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEa/c0LBIUIec2LR5RGOHqtMqvGvXN33Yywr2oxPsEU6rKp8kOS
 S2LEjxS1Ix6CktGURIrlG1STW9bGffJxRn7RICKeYq06mwi7U/dlKZyxmSUcOGasZsk=
X-Gm-Gg: AZFdTZdM7oGd6hzRgJDykRSAbKPcKgpWjDTU+0W01uGceRcdGgtHcFXprmRAR5vGKdP
 45+o4cjFewMjWh+hNJB4FaIjfE0oB5Q/wzVLgQ4TZD43CnPX79zQJUPe2uuJZsya+h1NQJRshZ2
 ctJouAOfffRA8/pzBDfM2ZGIShpjtcRG3kN4vu1A6/IbwYlquCmDDmSZUB69k6Qv8/ZX/Csbt9W
 MePv3vyth4O5iU9ZW+QcdK8GsD51hmaZcGyXZK9PLGcek4rmajLg77djungBNIn/781gOLwgVTs
 PVaCJwFhWmjJt6US0Pyu3NwHnUEuw0+dY83rv0jMUv1J2QqmbMDQ9/IcfMvqP1+bvQzkqc6Qu94
 SLU1wstCo+j4dn2bPhULPp3HQObwPlvyE8uqs15obd0RLj8IkVU40NBh6UMhoeKIb5itVa10gDN
 p4XtThY2D92pZMEica4pDEyXwYxuIwtQrWOVLYvVPk4U4pGZYxjRH7DNuixMejgOGVoaX4XoJGc
 Z0D4G4OwRUOEYEs+CjgwIVwQg1EICqZ9KGS8yc8WIlOnaMPs7Xd0EqZhLhZekk2bcgonbTqPV+u
 5+CSnDgFvHZT4VxAbQnZpdw8+rak1jTyzVAqfy4A609+SyZfgyRnkl/EOzVPrrM2N2bXT3pNqDT
 GYSztJhTdyzazWP6B6U+w6p7LSalXLJnBuQ==
X-Received: by 2002:a17:90b:380c:b0:3bb:c759:200b with SMTP id
 98e67ed59e1d1-3bbc7592293mr30114293a91.13.1798852247314; 
 Fri, 01 Jan 2027 17:10:47 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bc919094a3sm29220274a91.2.2027.01.01.17.10.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 17:10:46 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Utsav Balar <utsavbalar1231@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
 Robert Foss <rfoss@kernel.org>, Arun Iyengar <aiyengar1990@gmail.com>,
 Gyeyoung Baek <gye976@gmail.com>, Igor Paunovic <royalnet026@gmail.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] accel/rocket: Fix the removal of the NPU cores
Date: Sat,  2 Jan 2027 10:10:31 +0900
Message-ID: <20270102011031.594107-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101152618.1e69f08d28578c16@lapis-mainline>
References: <20270101152618.1e69f08d28578c16@lapis-mainline>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Jan 01, 2027 at 08:56:24PM +0530, Utsav Balar wrote:
> I have no RK3588.

Tested on a ROCK 5B+ (RK3588, three cores), backported to 7.2, without
KASAN or lockdep: module reload, unbind and bind of all cores one by one
and all at once, unbind against rmmod, and failed and deferred probes.
No warning, and inference is correct afterwards. With a test-only print,
the devres of every core were released before the array each time.

For the series:

Reviewed-by: Sidong Yang <sidong.yang@furiosa.ai>
Tested-by: Sidong Yang <sidong.yang@furiosa.ai> # RK3588, ROCK 5B+

Thanks,
Sidong
