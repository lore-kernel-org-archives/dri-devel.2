Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B65606A335
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 21:22:29 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1AD3910FE55;
	Tue,  8 Dec 2026 21:22:29 +0000 (UTC)
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com
 [209.85.160.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 43D0510FE55
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 21:22:28 +0000 (UTC)
Received: by mail-qt1-f181.google.com with SMTP id
 d75a77b69052e-5361e313e63so1879181cf.3
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 13:22:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796764947; x=1797369747;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8MrMuUX4xYktnfLo/7Rb8B0+0yLt1DDD6yiKWbryuY0=;
 b=o3TkDRgwnoQIwjLxMmZdpigJiFZ+LxVXQdnwqgJkxo0d1jZYAOL9YY+QjDRWw0jllN
 eqrb7MBSkMjqc+9enhSNrisrMklAiFIReYYnvs6Ld6le/rgjyEYFQh0UfvNAkVJcGC2J
 qStEy6D5ivrZk1FOIy5X4XwmuBWgCnFwG+kSX7aybE+DoDUtLkhBeZ/sqayoujyu7e6E
 cFh0PV38qvG9VNU55CsYfwcL3OjXdoKMKDb4K9ZtuU57Obucm9f/Dgv5I5Yl1evafuNv
 bRbrSoCwctpGP2Np1ag8PkFHarbCKAm6QKvO4H1yeRsuVReCRBdDHrl070Ad6DZidEHn
 oK+A==
X-Gm-Message-State: APuU4Z8/cH5Y8IjztcOyi1hVvyQulXRpq0J233n0zz7rDbyyEg0TbvfV
 5yZjlsF4ScEhwIncQnkkh9ocxjGq/KBrLEGWVyxv7wWMjoBdNqWNBfz7
X-Gm-Gg: AZFdTZeAtxZfP9COlm3KCaOcNIwdIPyrCWat0qJFFSAizKmVHE8b/maC21abn19N49q
 54cDGtm99YZPxul9Nw0L6d/X5ovlPu9nvhmLtBrGln3a8cHStuyPKvafRua5w64YB148otaAK1+
 SCxM0sYRfbp2bm8g6rFZ3tnwHK0ZH5bc10mPSv/iSklqqZ1dT+aXTx4WizP51f67sd4j0RLl+CD
 R0OJJLvSilJ6oOiT/lRDC1+dTSdq1J4YhS6wPyZzNESq4nkxKwd4UK3n5mqiXsAhj4H9n16Fhmd
 5qqOSch8DZZW2xXiXa2pKYrqmyKdnnmxcQMJQzR23YaC03grg0I3O1TmaHNOBt7a1eVHDGo6OdM
 3awRbdRC6W8aX+PTIIf4nl7Rb7LPGgD+hGCQhHcdds+CMp60so7/CjDMwBcIza2MvEvu/A+j2eJ
 FOM5XnhnSIyne6ti/kv8okVcqG9BlOm0lTUD9FbylDiud7esPzwgdqKA2h6/uXBLpxO3binEFMw
 jIXQrWhN539CwCN2wS8NFoVuffqP69p6pW428n2ahj4PpuRkqoSKUp8GlB3Ve0ozA6OG4zoR4ec
 3PDYHwmBXvAXFFaWQgN+c4Bil38TOstreBqo/7Rgo5rcz4o/AHoaQ+LBk+S0MM3EnKqf4lS06zw
 veChKeGC3LQy9DPS4oryokGDVpzgWMoIHdMliCyMmLAi+JRaHjhiI
X-Received: by 2002:a05:622a:2597:b0:55b:d0f1:1dd3 with SMTP id
 d75a77b69052e-55e7daa5d5dmr4720181cf.76.1796764947117; 
 Tue, 08 Dec 2026 13:22:27 -0800 (PST)
Received: from localhost.localdomain ([71.68.170.161])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55e7c444a30sm5563481cf.14.2026.12.08.13.22.24
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 13:22:26 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
To: Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Olivier Moysan <olivier.moysan@foss.st.com>
Subject: Re: [PATCH] drm/bridge: adv7511: Accept S32_LE I2S samples
Date: Tue,  8 Dec 2026 16:22:23 -0500
Message-ID: <20261208212223.11173-1-joseph@telaak.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261116-adv7511-s32-v1-1-40ae8228db42@telaak.dev>
References: <20261116-adv7511-s32-v1-1-40ae8228db42@telaak.dev>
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 16, 2026 at 04:58PM -0500, Joseph Telaak wrote:
> drm/bridge: adv7511: Accept S32_LE I2S samples

Gentle ping on this one. Is there anything I should change?

Thanks,
Joseph
