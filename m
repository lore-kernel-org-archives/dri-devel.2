Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD26606A68D
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 00:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=B8zXNtug
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6358710E0F9;
	Tue, 29 Dec 2026 00:26:43 +0000 (UTC)
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com
 [209.85.216.97])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B575610E0F9
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 00:26:37 +0000 (UTC)
Received: by mail-pj1-f97.google.com with SMTP id
 98e67ed59e1d1-3bbdb234b1fso2277054a91.3
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 16:26:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798503997; x=1799108797;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:dkim-signature
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Ui5r6nfbJDr8Vvbhak1aTeKnN0E6cY8o8i2CeTSwjrg=;
 b=iJVa0rob9F/TVRbWdwWIcc1SaFXzfi0fNIw+GZ29ikJavXkQkKQZ303Vxov224qK9w
 HIB+4KCHCu1PuPSaHVza238vgi3ipnrvRxe8GJ6/Ycdi9JiszEQBS+EO5s3ZcwIQXkOH
 6NZIdGI6eZSkowcZeEURadFdUE0SDN0nOT6dwGiY1cbFTWA9dLyXGl+sCh/U6Axl+qIH
 723Y3Eu9wLV4IVVh5d7AwqOXZE/omSTHAlpoqWPvm5gEUm0EYrzvBSMHotsk5SaEbLAC
 bfW8nIe8oHwue2ferXliDHOl4GwAr26G5kq+hWofH7qrXnvSUyYaYgW8Zh0ULNfFXWzF
 4vVA==
X-Forwarded-Encrypted: i=1;
 AL+hErE49Q/2JSDsGReu0g4/ODmU4u32tJFy9uvuZM2vakFljIcRB0DUUrLurTb/GTxJDdd+udA+5ch6mMg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHfvxZUKOdLaSqJOdOlklXK8jP2AMMw83kDtbhkPKkQs8Sn9Z2Q
 V+VGuVzEnN/PebbTsxgyc0f5AyJwuSRUKpPXMS5/rpJ5j+bvUlgBhsJhsSx+BPwVgClmeUMQ81K
 qhy85K3ce+UXeuCuUoqMhUdrCrMVNxsQY+K4rHIKrAQX9CNM68iktQsYdAliZf1IBCJ6fYGSI28
 Lun6B77JLUw/eAfyDLhHUFelj8a7RSsK/TovVyvuM5RJbwot6DIXpnLzrpTCjcbFnAf5H+w6zkC
 Dma6UGV1zCIFdB7n83JgdJv+ehx
X-Gm-Gg: AZFdTZezuo6H4/XdUhrtBBt891VYW+SpW7nSwGeZwZk3KdA5oSYBwxS9CeEJvoeFa/n
 Rp0iDvmaBibi5i45ko1zptBh0uxEQRp4wH9OBoznIUoiEts/fuSX8GAfFi2y5mKUp33Q/FUBXf8
 EpJEtldiZ4osEjCXKgg7gVpxJsUwtVoKWP/7n8hEIVFyh16E4CROSmTzoNSt8fsTjWp1+ktR0YS
 avWwM/Bjfh6Jilz8VUJ3nKhH1QYoyea2T8nauuIT7Dw2FUuEZjJo0gv+XG1HnpBD2FnK/qRDQFw
 E5yKQjHEOPb9vFt1vc/j7O2BOQ1cxsfKAz4sEwLEsQHr6StdHToWih6BWN1YK/ufYvKPxeJymTK
 qGzr6WQH/1BzwGPou07W/1/htGFHw/5NhAgKo9u7Y9NjvpCVY7igwbdRP9a5w64ik+PuY4/9JZz
 pEiCcVM7i/L1V+gOy6hONF0tc7D39m9v4sOnkvt7SDmfPlRjMV
X-Received: by 2002:a17:90b:1fc7:b0:3bb:8c11:c7ad with SMTP id
 98e67ed59e1d1-3bbbbbcb534mr16387164a91.63.1798503996892; 
 Mon, 28 Dec 2026 16:26:36 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
 by smtp-relay.gmail.com with ESMTPS id
 98e67ed59e1d1-3bc7a442e6asm1987273a91.4.2026.12.28.16.26.36
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Mon, 28 Dec 2026 16:26:36 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-5608cd83ba6so67392431cf.0
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 16:26:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=broadcom.com; s=google; t=1798503996; x=1799108796;
 darn=lists.freedesktop.org; 
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Ui5r6nfbJDr8Vvbhak1aTeKnN0E6cY8o8i2CeTSwjrg=;
 b=B8zXNtugSJHnI7p1MN7Ls31ZrPQ+97Z/dyzWVhEGjlvE7m/aWCKzu+g329q+rTZ0RJ
 BzCE9w/jvZfGXJ4R93ysT1ic2da9SETcNfIHt0q5u77cnPE6y9N0F3m67CVdJgSF9TDC
 JfipAbY3Ea1zP3AV4VSpCoLpldVdEaCo1/P7o=
X-Forwarded-Encrypted: i=1;
 AL+hErHokDMxKA5uhTOfrBnIiao9rBrrxjPHGkpCkDYfAdRMQFy/e2oZRTfZnlVBF24lmbInbsoRYLuKpMs=@lists.freedesktop.org
X-Received: by 2002:a05:622a:1b87:b0:560:30d5:737f with SMTP id
 d75a77b69052e-5608f48bd8amr372896801cf.53.1798503995814; 
 Mon, 28 Dec 2026 16:26:35 -0800 (PST)
X-Received: by 2002:a05:622a:1b87:b0:560:30d5:737f with SMTP id
 d75a77b69052e-5608f48bd8amr372896651cf.53.1798503995461; 
 Mon, 28 Dec 2026 16:26:35 -0800 (PST)
Received: from localhost ([192.19.50.250]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-560971e9d30sm151229811cf.16.2026.12.28.16.26.34
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 28 Dec 2026 16:26:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 28 Dec 2026 16:29:02 -0800
Message-Id: <DNWSID0MKFTO.3I2DDC58XVJ44@broadcom.com>
Cc: <bcm-kernel-feedback-list@broadcom.com>, <linux-kernel@vger.kernel.org>,
 "Martin Minkus" <martin.minkus@gmail.com>
Subject: Re: [PATCH 0/3] drm/vmwgfx: Don't let the device write into the
 next kernel after a kexec
From: "Maaz Mombasawala <maaz.mombasawala@broadcom.com>"
 <maaz.mombasawala@broadcom.com>
To: "Zack Rusin" <zack.rusin@broadcom.com>, <dri-devel@lists.freedesktop.org>
X-Mailer: aerc 0.17.0
References: <20261228224747.1196706-1-zack.rusin@broadcom.com>
In-Reply-To: <20261228224747.1196706-1-zack.rusin@broadcom.com>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

LGTM!

Sashiko bot brings up some good points, but they can be addressed in follow=
 up patches.

Reviewed-by: Maaz Mombasawala <maaz.mombasawala@broadcom.com>

--=20
Maaz Mombasawala <maaz.mombasawala@broadcom.com>=20

