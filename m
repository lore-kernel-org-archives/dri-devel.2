Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74CEA606A327
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 19:46:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FXbR3ShN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D583610E7EF;
	Sun, 13 Dec 2026 19:46:40 +0000 (UTC)
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com
 [209.85.210.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E626810E7EF
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 19:46:33 +0000 (UTC)
Received: by mail-ot1-f47.google.com with SMTP id
 46e09a7af769-86430b4ab3aso1691981a34.2
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 11:46:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797191193; cv=none;
 d=google.com; s=arc-20260327;
 b=HJ1eQ3Fm5TDA7mXVUeSSjqaNs2RLuNjLuieF7R2Fmn0Qh/SQCy31JsWGe14A3sSwp9
 QBVLlnJrylFVDVNQlhEPx1u9rAKL6PIZrp9sJpXoWBlVC/vfr/4f/vtAsJ3kYwX8ke1+
 buhcA7HYnj0eJEt0FX73UGydXMeoMqW+LFqO3ulz7Ktm3cubl3vxjCrjnXdiU5YPVNKv
 RGxCOABicnuNG3a47uJRg5k/72Npd9yrCcSYYFBOD/I6xR2kXeaXUh23yB9ZPsy2dxIa
 YER7RJGMyeaQ12NhJ+q2vyf/FPjrxIkalbdyR/5z7YPXCj84aIXB8vgYFHRrAUfWVR4u
 Y/Ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=P1nCl9DFxeeEdWKcRmInYbmDE6OAmH33Jxp1+QgmpNw=;
 fh=l8LTKIlAYBtSLvna8N+dzvmaSxoPRktZLvxjyeggWnk=;
 b=Lamq5Mc2RxEk4zoEp4kQhNSKzlWee5tTEYJjVECsITn0RYbBudoSTeuWw2eMt3fSpM
 c0Xzwdowl6EiGe9nvQppqVCpXzKgKcTCHsNsJHqjkVy4FHB1l0UEj27FZ8n0a2rKn4Rx
 fybTqIwvLhQ3gQru/f1mBTn3RHHVxBfzI1hUWHb7Q+mM4/v7E8HOE8ZJGgsclnkwof1D
 HVm99SBekYdXCZNiZC8tiMPpqoO+4heQDghWAJWL+fzJc7XLDKkJnCkraINDQegTToyJ
 9aXxph4YuzXeaXlmzaZTJnJJAuO+QH8ZXrzuyZ/eZGUVf3XlKZqmMUymTrI3oZtFUtVE
 GOrg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797191193; x=1797795993; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=P1nCl9DFxeeEdWKcRmInYbmDE6OAmH33Jxp1+QgmpNw=;
 b=FXbR3ShNWCepIh5oMHZYOLERaPflpFIkvjfSqwCfYSMYDwCJK3FiV6Pu6K5PT/hJqO
 SmOczWsab2qQM6vyT23p9MeAGZA4VJWQ63CziGTw84qiq2ln6CymLjFcERwSjvnbWGTg
 wmrNVpwYG/StZlI1BPfqrZV6aDyxfoblf+BkysD5ha3aNxCw1Nr+uKkgpUxkXhXSvLE7
 bBjYy9CoUutxVlVEyo1HQRUF1DMHrCXKsHvFwLuC1rymu3o87HFEGZgy1ftkGWfAO0Zp
 kYBz6hkdTflrS18DhPr876tlIRE9gHbQf9y3UYM/b9DzL+4T5TYXUP60uRYfof6HZybR
 PU6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797191193; x=1797795993;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=P1nCl9DFxeeEdWKcRmInYbmDE6OAmH33Jxp1+QgmpNw=;
 b=QFSOCQwvsFGBcLpozC/ksGyKTWTGCJDzP9b3V1uvQoklvRWQnmP5fgC6kjDuNkcp2j
 rHwBIq7p4Ek3dzyn71IVnSqlumAZFQoVGzT0UVewFE8zDYyfSwug8zyhAAz/KRR7k+JI
 OhJ94vQyFl+NKXApmZSNpdZZU/zngfzZm+gs0c39l7uqKoDbYWMgyKPF3TRb4KTErUVu
 Sfe4gIq/Vt15d3y2aEWQf/yqyju2/20sByy5Zu6rQyQOWUzDecdJlkDN4lgdNH+CfZoa
 ek8U0RsuZ8bNSyokqHU9deUYa5CzoU2++LiJhxamTxMpx2QdIMxHhAdp5+m6zlZwPz2h
 bkLg==
X-Forwarded-Encrypted: i=1;
 AL+hErHkH1joRLfikMZGtOyyOvBFMt4sFX4h/JBPp+KRvyLlyZfQiTAFWIZW6qVNMPEjZ1P0hLWxxqlAnz8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9g4lolVbutOwVbDZWI3LZkhTO3XV1/S8QsxR+pr0lPqIa6NwbP
 ZDqeRWNK9zsZwZr2a2YwKfsLmW5j+4XibH5Vv/7F6zzhKyyM1IUSH28un2nx+8IOo09CAZJfAmA
 foehderGhzWzYPDogZyoEh5I6goGW6Uo=
X-Gm-Gg: AZFdTZd5dcQu2MmcZcT3Gzx8xuLpBwRitmJ2DJTNQi3Vpc4LNEo9Y/EnRy1loeN496H
 N8Gvi2lbO0v8xEhSWH8JAVW6RPT4J9y6Atbe+lOVxwsffK5zKeUjdwS8kxFPCLY8f1EBxrKyRyy
 P8fK9aGnEBCjmJU2Dk7d36u9gKmGzRRSSbOCoTyAWppoZ+2mqfAsGob/Rli0+mPQKV35tdPDg3U
 4XcZgQ/rI7WsOfM1Uysim5ADxPjWnufKtRQjfF8ZBZOQPBDEt/SptyKDs5YmN36H9mKtFvIBXC3
 lJeaXZYBZEINVXb57ZLQKG78ZTJ7BJNIhkPe7uCH3L1XFplK/AsE48nXhTMY23UR7C3kDMdcTCV
 nddc+NyLZYEFY2TNDlPn6bDF1cum44kmS3E/hrg==
X-Received: by 2002:a05:6820:998:b0:709:529a:478f with SMTP id
 006d021491bc7-71c623cefe7mr4346237eaf.60.1797191193007; Sun, 13 Dec 2026
 11:46:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206154859.87489-1-himanshu.bakshi478@gmail.com>
In-Reply-To: <20261206154859.87489-1-himanshu.bakshi478@gmail.com>
From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Date: Mon, 14 Dec 2026 01:16:21 +0530
X-Gm-Features: Aa3M54r4EzLXRtW4VMkNxIbJPnM3NNhVoRsbECPGLSTyYbfBhLyPEQw_ohMaSZc
Message-ID: <CAGLmz9J5c+w4mmTmvrQUTT7hT+oX+w2wuTfLYkUHBnR5pVjjSg@mail.gmail.com>
Subject: Re: [PATCH] staging: fbtft: remove macro trailing semicolon
To: andy@kernel.org, gregkh@linuxfoundation.org
Cc: dennylin0707@gmail.com, cenzhang@linux.microsoft.com, 
 dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org, 
 linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andy and Greg,

Just a gentle follow-up on this patch.

Andy and Ellian have provided their Reviewed-by tags, and I wanted to
check whether there are any further concerns or whether this patch
could be considered for staging.

Thanks for your time!

Thanks and Regards,
Himanshu Bakshi
