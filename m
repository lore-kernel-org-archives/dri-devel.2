Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9901A606A330
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RT0qM7ZE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA3CE10F4CB;
	Tue, 29 Dec 2026 10:23:30 +0000 (UTC)
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com
 [209.85.214.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 79CFB10E32C
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 15:54:21 +0000 (UTC)
Received: by mail-pl1-f174.google.com with SMTP id
 d9443c01a7336-2f738ca2b60so28257685ad.2
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 07:54:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798473261; x=1799078061; darn=lists.freedesktop.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=OQ6kTIxpzuNOlbQlgjN7YXsUbtOVeE08GaXWGxz01+k=;
 b=RT0qM7ZEUTFv9jWjKLiTrl4lF8YirFnuWfvgObgJ63KL+8hFhCIVE0IlNRLmKmnJZb
 8CZQsMbMJ6ZtaYsYfFTc96bCbuPvU4vc1UbrDIfEO7hHJrQ/aHKA8Ev+fPXHR7wHrZ4P
 INCujrB7gXNoJuvKxwnt5nVyfHlZtbXrv7bzkkDpz5ZcI0GwX/MbGA8XWU+97dgeZG+c
 rDZxJi6r3kHF/97ZJrUsLCUB3KKmGwf8MIcj7BEZ5A8b5mTp7iCvF7H32W+mU/yBmWHx
 HFAKULi/TTyXKu/f/823KUAMwbql3683GTH3+h0selKGlMDB4YMSlVNxhTU/vaM2v5OM
 t+nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798473261; x=1799078061;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OQ6kTIxpzuNOlbQlgjN7YXsUbtOVeE08GaXWGxz01+k=;
 b=EgpCV/8SXkV4LOoMJltovvGo4/HSCoaUzV2Ec31Ol7peOXk1uXxGX4PRQziG+RQ983
 6QrO9Jg7nNE+snvh6fds6QbSAXjNPL0V08IERrwa7uOEj6VW8hiPv+WT76rLPcu9pddJ
 zgoG1ARGzjRU6KyeBKIZ3Dyxfi0zwUgWa26cKk0DxwehzXvYiMDGEsjnlMUpoj2Q84lB
 KjDIDreTtyIQhx5gw9I3zIK3k/JI3dU0B2utt5NdBRPL8F/iRBs5TcEAJ4xsOVBS20Sf
 R06X+Gqt4dt9+7m9z+lRY8o/9UkYKbWr441dZIkMPTAHAOACqLnofahP+QWEhh5J7Xq3
 WA0w==
X-Forwarded-Encrypted: i=1;
 AL+hErH+X8gbCBolwjMRTobPXWtlrM3HpkETMleGmaAwRZnuub/5+Rj1VqFqE+DmFp0ZKdorOgymxQ7PLhU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE7OSho4wjGbSUZWeohnBqH9fSITVadoFovjn/a8mX/aSNUswHf
 oLwGw9Vp4747fdBXM64ek6KauQQXY5UnH3TFUsqYmdDkb2euR0SyBb8R
X-Gm-Gg: AZFdTZf8CayJ78U3/p/8vhQ6mQ/x7CM3vTHob8sLH2nv4hjYf3c0XcsZqWjKCAkjBKD
 9PAsjThAF0XOfKvqaKn4Qrba9wtKImqOGVbgCswZIbXR6DGRkkXWI0bFpyWrKD6+gpbH2+8AgCf
 yzjaS3RMgDz8pgLmU6cVsSY+sFPe2zqOAIcwbVxWXF1a0uxZovqoyWccL7GcpA4T2qN5vqTn4mC
 ugaujWCDs2uTJ0Or17qYkI+Pug5fyG22yiUg9z9zkJnvmfXA55IoubNDncqPUW4RddVSidmawEx
 94SEMKYZ2iskiVXY4iG/y37nvo1GyPNLdAfGKVYtiJeNM9tgQla5g1l91t1YqoCCmosZqOBJh53
 50l8E/gwh/u9NkF15t8kAyK68ZQv42MW5tS5iOsb+ylYjup+gUSlSx5c6QakPhOU4JGWQgQW5GN
 3O7IdHY3Azhy0HE4X7ioy4kG7ktSNMOb1rM9JRShkBRcP05fxHw3GarVitf7UzXUKaLAI9OWes0
 b+cq/ymMQit6j2YYRzaQOqnW+o9rj1v8MV/Ig2mdOUtKkyKjq/H6VbAMDBvGkBqJQ4fIjsv8HDk
 bha1fw1Iumpjn7TPnf5lmGwshHCulLI6e1pwxj5KEql0YfXxjUtwiI9FdFTbuemtFDQ/Q+7EsUj
 LNydYjSnBMWK+dtC7JhyJmrLkz+LrGn4XcrkGxGYAAFKZFCKJDg1sCuSjkY2tJSDnUCYes/Gyjw
 ==
X-Received: by 2002:a17:903:2c7:b0:2f7:2041:54aa with SMTP id
 d9443c01a7336-2f772394c06mr157680245ad.26.1798473260492; 
 Mon, 28 Dec 2026 07:54:20 -0800 (PST)
Received: from prim-reaper ([2401:4900:5f75:c22a:2caf:4661:aa2:ff2e])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7323c9782sm162411625ad.57.2026.12.28.07.54.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 07:54:20 -0800 (PST)
Date: Mon, 28 Dec 2026 21:24:10 +0530
From: Tegan Jain <teganjain527@gmail.com>
To: Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: andy@kernel.org, gregkh@linuxfoundation.org, 
 dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: fbtft: fb_ra8875: fix newlines in dev_err()
 messages
Message-ID: <azKFeYb9sT76o_a_@prim-reaper>
References: <20261223195533.698589-1-teganjain527@gmail.com>
 <CAHp75VdhUMBy-KNPToDjfEOv3Q1HxRh1TQH=kNryOYiqRisjLg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAHp75VdhUMBy-KNPToDjfEOv3Q1HxRh1TQH=kNryOYiqRisjLg@mail.gmail.com>
X-Mailman-Approved-At: Tue, 29 Dec 2026 10:21:16 +0000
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 11:03:43AM +0200, Andy Shevchenko wrote:
> > Fix two missing backslashes and one missing newline in dev_err() messages
> 
> Missing period at the end.

I'll keep that in mind in the future, thanks!

> > -               dev_err(par->info->device, "display size is not supported!!");
> > +               dev_err(par->info->device, "display size is not supported!!\n");
> 
> While at it, you may drop at least one exclamation mark.

Noted, going to drop one exclamation mark. I'll have patch v2 ready in
24 hours, thank you!
