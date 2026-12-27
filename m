Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D78F0606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zFhv6WNV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C7F87893ED;
	Sun, 27 Dec 2026 17:52:27 +0000 (UTC)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com
 [209.85.128.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EC0BF10E29C
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 07:25:02 +0000 (UTC)
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bdc09f8e68so39679265e9.1
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 23:25:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798356301; x=1798961101; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=GZ/xfMpAfSf2KwPqh/OpyPP7AM8Y1ESrO2hOmxdp9NE=;
 b=zFhv6WNVosYL0qPbscpNMATLhqCtTuYIZ8Dk3/EMOLnvFxXdv0EFK6YJswfOy2sB5F
 oq/+7tnPhP9hxQBEXp9P1QzCNFbLnLgzN4LdG6NjVHFB9YAhkVRojr/ByjENC57MQPj4
 mr3KUCyYTbwWah8JkOXt/WTVclfZgnpuTPMNzChY/GHDoOMkaLVlxyVhUP8U2uMy1MEq
 xw1jTg3YhUd8Cwr9ZlgmmMQyrQ6ZwKO/MOs35z/RPcOTXlWLR3XhwNddsn1MfmG0ASNT
 4WWsuxhEu+glxjmjyRUqUvLZAcP8pquDKAQNgl3XhwnkabY2HP6oy1bzi3v2Kg1gMfEY
 ZQLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798356301; x=1798961101;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GZ/xfMpAfSf2KwPqh/OpyPP7AM8Y1ESrO2hOmxdp9NE=;
 b=fwpiF6/IGqAgAwZHZwf/JbFbLpQwlctx6VYAlHNgmuajzR1viaGNbYzpZhRoNr1Wxh
 UFOh10ymOa3SMrcgXCas++7SX2OhmR+AHwUraKEjwetB3TJ684TFck+xeoEHtEKx28WT
 y91Sy+Mr7+s7pBJt+FGObJCsdOljlGoUZs2TYuYe+WxVIQ+b1jlLT3ESaBYP/8a/k0qe
 YbwZJ55iTytKrqNq6Qf2aCOJMqnT/1Mg6B32ggFC91fyKR1QKTGhqS5A3ZDRS22jgREa
 kmZrnlzFeThSeubtxuxYepfAzLsWlYufm7oIsKwb+2QKK7tck+kjCp+K/HJ90UdcTe9Y
 hK0g==
X-Forwarded-Encrypted: i=1;
 AL+hErHqRQ+Lq5/7RZRiaIQkqiL7rLuXOrUI+9Rp2KxfUmZ3tzg7SuZC2Kxuwh/VztWxEKX/yXjxQfba5TQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEevOpaQHMhHyU/n1Y5bB26CGkIoPX3rhZ+7fAtnald9qFo/QTP
 ek05/Q3LaUcGKy13GabdufNYuDzd8sr12hcGMCGV/hYReOKDpRhmYaHX8f41ryx7tlE=
X-Gm-Gg: AZFdTZfITAcN2dIzuak4Zezxprc0bFvP7zOzQeDfN2uv7nvZI1YdD/grjEKHl8uwrlJ
 D+wqklH3SUPBZnDBiypMUcRkKFPTml3TF6CseGcbIQ5oPm/srs/ZNWAaWfgbqTiJ+r6T4Qh0I68
 ca16hm8hJpWjrS33opCd/g8wMasf5OaA22+BLAoAXu3TQ8AUvNHcuh+LBdcmaNJIe5LGw70AxVt
 HiXvAJzcFLFAaY4+mS+CjFj7TE8hjjsarlqMa2mZc8pxYval7e1d1g8+GNFm6Enn1OhvaCNW3Ry
 Ex/8LeN6Kmq/szGQhrR9CfFpEP6MLQKK3SGmZs/e2QozqEEjdDlezDK5DVSYM6KPg0ybixvOZR+
 7S49vnT8qa7ymD92nko03IGLanbKQhE225pD2oUKKGbCUdHlwz0fU5nAOTfB4JTXUUk15BPrf1I
 KcjIUQqZtnDeK3rEhH9LuLJjQZLZQ87TyFFjCbSsp5+R7+Q+zQz2TIINEifBN/6xUgRUf3cej1Q
 X+XU8Czxh69PeYxx//XTDmMgC1Fd79LCiVAcCEHrfZSS+lZASHo/gkaZQlmOGqybTHvIMnRJt8h
 CVuVmf4kT/Q4+F++MSdN7E9N3qdMhfoHqHEuNo1Phor1tqhE87YgO9mLHVty1aiejZgktKPBjS7
 6K3UdfjGkXK3w9GCBeqim7Iu6fCrufBQdaG21ljLrC0KLgrGI8p5hPjBiGaxolR9oGOQ=
X-Received: by 2002:a05:600c:a00e:b0:4bc:1aec:987e with SMTP id
 5b1f17b1804b1-4bdcf8b5779mr273835075e9.20.1798356301141; 
 Sat, 26 Dec 2026 23:25:01 -0800 (PST)
Received: from DESKTOP-MARC ([2a00:1d36:9c45:b400:6b:8c9d:91de:5d8d])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee0f4612fsm52855318f8f.9.2026.12.26.23.24.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 23:25:00 -0800 (PST)
From: =?UTF-8?q?Yusuf=20Mira=C3=A7=20=C3=9Cz=C3=BCmc=C3=BCler?=
 <ymiracuzumculer@gmail.com>
To: Sandy Huang <hjc@rock-chips.com>,
 =?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
 Andy Yan <andyshrk@163.com>
Cc: Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Damon Ding <damon.ding@rock-chips.com>, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Subject: Re: [PATCH] drm/rockchip: Only expose dirtyfb when self refresh is
 used
Date: Sun, 27 Dec 2026 10:24:56 +0300
Message-ID: <20261227072456.1858-1-ymiracuzumculer@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261227064914.1999-1-ymiracuzumculer@gmail.com>
References: <20261227064914.1999-1-ymiracuzumculer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:52:27 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

I have now repeated the measurement with this exact patch, on the same
Orange Pi 5 (RK3588S) with 6.18.56, dragging a window for 20 s:

  time in D state (wait_for_vblanks)  0 %   (0 of 1916 samples)
  longest uninterrupted wait          0 ms
  waits longer than 30 ms             0

Xorg logs "Disabling kernel dirty updates, not required." as expected.
This replaces the first note below the --- line of the patch.

Regards,
Yusuf Miraç Üzümcüler
