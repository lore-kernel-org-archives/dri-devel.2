Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE58606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 21:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HG3T0Wos
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B83D910E08D;
	Tue, 22 Dec 2026 21:58:54 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E57AA10E08D
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 21:58:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797976727;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=wS9Ni/THMQH8oLZitH8xZl+mudP1aYQhRW37mdCs9/0=;
 b=HG3T0Wos9zr/rW7aMfN9PM56tSIjWWLHxuMi0+avfehbKjaVnA+MpcCnZZOJzLh3o5R76v
 8WvkSiHVOJCaDWJBAGME6IYGCECrPWJ6sDuq4VSQJiT5jR+PZ45Qu9Xa/7mXqElFD25Bhh
 96LSp0QJ59bw1pa0m2enRMyyUIwDaL8=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-361-QHfFvR6iMBuM6KzVqfi_2g-1; Tue, 22 Dec 2026 21:58:44 +0000
X-MC-Unique: QHfFvR6iMBuM6KzVqfi_2g-1
X-Mimecast-MFC-AGG-ID: QHfFvR6iMBuM6KzVqfi_2g_1797976724
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4a0284121c6so17613215e9.3
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 13:58:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797976723; x=1798581523;
 h=content-type:mime-version:message-id:date:references:in-reply-to
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wS9Ni/THMQH8oLZitH8xZl+mudP1aYQhRW37mdCs9/0=;
 b=plPWVzc1s6MvT8cIOJ7vFt8nxUa6HMPMk0VSlkGbQNfNqAhFu454VWAh3y4/WQd2mg
 XRBRCMT2NP3PJmPL0w60esw647y7sMvFjlcfKU9cOK3knGd7tT6kIBILPX4F3rXfy+K6
 5Rd6FqYnMCKepXZV5kE88D6oMYVW1vvHdDKNyg+/yqMzwCOHJOlisNFSeo5lHD9q4yD7
 EDqFadgKJDfL+s+c349D+7n0TGFoSWt0bJlqkKZrFqGYGPVlN358w1mKV9qbWzqiJrHv
 qLR8Z0U/Aj538LTJXmBLE1JNOTRW6DcnKapSv3MBJLNHtbLduzGZ4wkVu7esG9r6Krbb
 pl6g==
X-Forwarded-Encrypted: i=1;
 AL+hErEQiTCDXJ54lOZcFdZp8AR59R7r7KBTuiF4cAH5CY5mHbOWvyzu1BRK0ipR1BKxq/dA7vZbHe/h0AA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uET9xEZ386kw+IMhgTWlxWUvn0wpEnfQ0DBbLg+bNAvTIGUdDOo
 bkmFQ5dD+pLi2oI1NXIJXFhJ+M/QorY9HhjrfTkrjHwgxSpERI7anBXiOiaYhlXPoHW7R/ikugE
 la6v57Iu89E75lqzWmYikYsEnJG+Q1jp4c82T4rlnmZii4NjPQiirQnTfZi0r9cUli64oKg==
X-Gm-Gg: AZFdTZe6uMzkoRjyJXcwVo0vlRJhXzqOYfBABjqpoqyED6vgJNth6U7CDCrA6DT9WZM
 sOPD//f4fQFSZpmNuR026G5/aANqnGrpzbSG4FF4WLprWLiMYF39k5x0f0YlIaMuRbN8BKxrtOa
 Fiit70bntcM1Fzxa2am5/o2buROwK8P5WWI36zWX8eoxzvpDCzT75KAFZWckahH4WOgeFcsMAnu
 +63ewr8pIn4FtyQML2q4IEG0ln+cDRjmpPFwjNz8hZXifVxuhu/T+itXoLG9xfvpAJstiqXZDlJ
 kubhYodLF/oyphDBw+k0UG7b29jR42U+dxmtVFtoOaHjuhl8fzxPhAREoxyTOe3Es2KUItEAYpJ
 x42qowmlsuFJ6bZchIwbJAictlCgDKS6Z/wyvLsewfJgzq9PiJhi/BgTasZX4R26YHJn4m81ab4
 YoTPxCM3HVvJ+hOrWq1f5u94gmjA8GaPY6knRlqQinUmVQcDycpA==
X-Received: by 2002:a05:600c:a47:b0:4bd:b99b:cdc4 with SMTP id
 5b1f17b1804b1-4bdcf85bd9cmr69063795e9.2.1797976723493; 
 Tue, 22 Dec 2026 13:58:43 -0800 (PST)
X-Received: by 2002:a05:600c:a47:b0:4bd:b99b:cdc4 with SMTP id
 5b1f17b1804b1-4bdcf85bd9cmr69063485e9.2.1797976723071; 
 Tue, 22 Dec 2026 13:58:43 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdd83888d2sm7416595e9.4.2026.12.22.13.58.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 13:58:42 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Fabio Piparo <holofermes@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Amit Barzilai
 <amit.barzilai22@gmail.com>, Mario Limonciello
 <mario.limonciello@amd.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Fabio Piparo <holofermes@gmail.com>
Subject: Re: [PATCH v2 2/2] drm/ssd130x: Parameterize ssd132x family and fix
 SSD1322 support
In-Reply-To: <20261222145500.513462-3-holofermes@gmail.com>
References: <20261222145500.513462-1-holofermes@gmail.com>
 <20261222145500.513462-3-holofermes@gmail.com>
Date: Tue, 22 Dec 2026 22:58:41 +0100
Message-ID: <xlv1zetxm0z2.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: MmPYyHunUbH1g3QYO6NqrdjVaR7a6wAEi8m0Pa2sago_1797976724
X-Mimecast-Originator: redhat.com
Content-Type: text/plain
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fabio Piparo <holofermes@gmail.com> writes:

> The SSD1322 has been in the match tables since commit fdd591e00a9c
> ("drm/ssd130x: Add support for the SSD132x OLED controller family") as
> a member of the ssd132x family, which was brought up on an SSD1327. The
> two controllers share the 4-bit grayscale pixel format and many opcodes,
> but the ssd132x path cannot produce an image on an SSD1322:
>
> - Command parameters travel on the data path, as on the SSD1351.
> - Several opcodes differ (display normal, multiplex ratio, contrast,
>   and precharge voltage).
> - Each column address covers four Segments instead of two, pixel data
>   requires a Write RAM command (0x5c), and pixel pairs pack
>   high-nibble first.
>
> Keep the SSD1322 in SSD132X_FAMILY, parameterize the shared ssd132x
> helpers through struct ssd130x_deviceinfo (keeping buffer sizing, pitch,
> and packing at two pixels per byte), apply col_offset to the column
> ranges, and add SSD1322 init and contrast helpers.
>
> The init sequence follows the Newhaven NHD-3.12-25664UCW2 datasheet,
> including its analog settings for the module, with the default display
> clock set in device_info, contrast applied through
> ssd1322_set_contrast(), and dual COM line mode enabled only up to 64
> rows per the datasheet.
>
> Signed-off-by: Fabio Piparo <holofermes@gmail.com>
> ---

Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
