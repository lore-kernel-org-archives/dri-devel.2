Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C129F606A338
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 02:26:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYL2Mv+H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2FD5B10E47E;
	Tue, 22 Dec 2026 02:26:11 +0000 (UTC)
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com
 [74.125.82.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ED58E10E47E
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 02:26:04 +0000 (UTC)
Received: by mail-dy1-f172.google.com with SMTP id
 5a478bee46e88-3875618ad88so34193eec.3
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 18:26:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797906364; x=1798511164; darn=lists.freedesktop.org;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Xi3lrLaWIU9G6HPh0olZqMZzSnLUx8q34/tNSFL1u+U=;
 b=lYL2Mv+HJR0/9wWHz8OR2Tfvt0udkeUahMqsPoEkryK5Z0BUDJ8YqjfARlp4IKYFBn
 RcfAfWYy0yU6quSqa/7MlAbjNM3ry5Fjs0VSycN+GMCTV4FpEYxKETaTLg6oHh6QKv9Y
 jdTIOZbUR5c0IPRH2dQUFDTdMwDDun7GlcY6BSL4sdCPz2h8KAKyBnwZztDBGAwAL4oS
 Ri0mV0dHPfBrFvVgvKmdp0m4hJMoOHmRs//NJ+OS0sbqvsyirWPDafIodKIZN3bMGygZ
 ZRhMElP4ruDJwvbWMUjnOnRR5EGF0c2I3EIcntKPrTGxmaUxUoHrnexbogCzQ2mFTqlj
 PdeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797906364; x=1798511164;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Xi3lrLaWIU9G6HPh0olZqMZzSnLUx8q34/tNSFL1u+U=;
 b=sQ5ARvCIGKKgMaLgrIPSTRIWimHsjVFc8zrSGfqo0rX2FVDFtCxqqPMwQRTMSN/AqJ
 wlKHJYA3VkXGSqLAOl5WWkBNisItkKnU/YtW1E3Ik4PU7+MCnUA4K0/YmnMWLsCf6sVc
 QGfpoAnZ2g8MR9Bg/iZXgB9B99HvgGqHVN+0mbO2GKZET9dhniFRm8arhImPGb04b3K/
 LFq9mOLZf/4hRRoZBIIA4GFrv7T/lk4AjpZNRh9Gpx2mkAWFA5KxNpsh4y6N9bCxPcGF
 noLuLV3bVoZewop7+lqBu+rfLPjfG4Fe1M8BZcnleHOw1uI65PyUjTnhKbw9Pfl/+6i8
 ruUg==
X-Forwarded-Encrypted: i=1;
 AL+hErFPmK3t5CtLdDjGrt/zcw4QQM3bfvux+Eludt0tEtqavdZPjZ5/7Yapg5+bCW3EffGkrx2imHtZMrY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uECkU/fJ3qZOwgpdpjEpSpgFRtiOXljPtG4CCqWLP5nNteDXotu
 OMQMnfxU8xVzhId+0mqP/o8ZUQH7eTft+XPRArZMeDMnTBbsK5p0KpEL
X-Gm-Gg: AZFdTZfzpiqLaK4qoQ067GNiWrZH6ZrPvw/Ov5njB+rYUHodcf9BB7mM2SSfaP/Yo33
 XyNuH3YErUuL4b6LrUal9yDB3clcgDYzb1OdpCpZmka+1ct2MSX0izG/+3zQGhgokkhZ1cRBu68
 FdbJyus/0fUfbcbe2P/SmqAu7bcY9OFziN2ay7QRwoTIo1j1qNDLYbseV1icKpmlg/j5E6ddlrr
 T6oSSM5TnB8gbCNpVzXa5zaWFp6bW1JnJtGmPdQR14jpBYtpzBZdAhV98QPfz9Q3F253Tzi1tQb
 AsyNe+ya6Xsnbifo7LJMKJcPPgX+hh+pf/4frSpgad2ImqLhk9L3Z3IBnG9c2CzYK0Q+oZHPUkj
 vb13Ba4GjBB9YDtt0Z2hCQJyXueXqJ1gASLKbwMB5HbmAAQ8FLsKokkAXI7ZuPOz/q0Hae3xkVK
 slhcvuqNzGBCkEscSJxEaA4KmG2qZQTl3YIXbvoPlK4oIJNLJKxNvukY2dPd5NUJRZmjq4uxOJH
 aiquyeTh9W8KQXAMqeKLMYgiX7/cxMoSFBxPOZwSbGSJ5K8IBKKetoaXWRgMo3hHOEQivg/y30E
 sIRkIhn3Jf4CVNUmblPRCHR8igFS1I8=
X-Received: by 2002:a05:7300:1141:20b0:38a:b527:8597 with SMTP id
 5a478bee46e88-38b27863d1dmr698769eec.2.1797906363960; 
 Mon, 21 Dec 2026 18:26:03 -0800 (PST)
Received: from localhost.localdomain ([2602:f656:3::4d1])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a337c55sm28916438eec.10.2026.12.21.18.26.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 18:26:03 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Felix Kuehling <Felix.Kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Christian =?utf-8?q?K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/amdkfd: protect SVM range walk in
 kfd_criu_checkpoint_svm()
Date: Tue, 22 Dec 2026 10:26:01 +0800
Message-ID: <179790636185.778303.9930371178327367180@gmail.com>
In-Reply-To: <20261212051511.208514-1-wirsbf@gmail.com>
References: <20261212051511.208514-1-wirsbf@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

Hi Felix, Alex, Christian,

Gentle ping on this patch. Please let me know if any changes or
further feedback are needed.

Thanks,
Li Sheng
