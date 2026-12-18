Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8819606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OECFyBlt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2317410E5F4;
	Fri, 18 Dec 2026 13:44:22 +0000 (UTC)
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com
 [209.85.216.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A220D10E5F4
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:44:15 +0000 (UTC)
Received: by mail-pj1-f44.google.com with SMTP id
 98e67ed59e1d1-3b44bdcea8aso356661a91.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 05:44:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797601455; x=1798206255; darn=lists.freedesktop.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=SnYFXhYko4MaT+zbqLJMq3ZTm3XTI9zC7FKROh+Z7AQ=;
 b=OECFyBlt1erCIcskqCFUOUjDb1g0rjijyAmlxPTVAPhN0925byQSnLrtwx6Gc+f1hp
 eBlbZIorjxDfC1K1VjCD7r5/CI9zD+gbfPaNCzUSp3YPIbY2T3mwpB+HbVFWQOsG2SEy
 LG0khX1fQbWjdHjohfCfP3gAVZ6/v1vBzEV7Aeg1/spm2dPDHnJsWHbsXJcHYP5S+qWE
 KQNGng4ZEB/l4YgAt9oGcsxvEGd7101FT4s1R9P09StXNbICWBFl3z9ee2Hzt27IZu9S
 d2TL99H14lz4B1nnrpkK8rlj48wdB47Fkr9Bm2k5DWZ3sjNoHmwmVNkyaMU6elL8joH2
 Lj9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797601455; x=1798206255;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SnYFXhYko4MaT+zbqLJMq3ZTm3XTI9zC7FKROh+Z7AQ=;
 b=Uk6El93XzS05nfAD563LLdCtLWHO7+QsZPrR1Y5gu5bvRL86b5HZzL+aI4MmAimhCJ
 dtB+IGlDUFXg/Eq87VcIlSf6rmpkWNIkuVRzLpNyIi3eBBUfP3W1YVxVlGypBio+WWi6
 NP6ufUD2laQ7XVW8N39H5aLePxnAoQj+qqPM3kH8WLPZsMcfgSMSWhBaUudhb5nmqNcI
 covsTxCTPSWHO4kVCc9KNaTan60OvJFEkblSvDAf7ubunRS8EqPpMlgYuCqc7flNLviH
 YPts4gGl4BDIletSI9W9Ii3EFk2CHfaRQakHj3Hna3arBc/98rVw1QPY5SirvrKu6e0M
 Ti9Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGUwlYNDOBMm4mG//9CGWooT7x9hd8qCLm5TlSUVe4521N9Jd7JsXVvPOV05Rwk6QDwtTciqeAa6Uw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uETkKKStI9+pGvm/WMbc1TNog2UVQT7oVFtVQ8WbPYyoMgtrbs5
 guiXX7yvWVRlN3tDi4+lGAtstFTXGj+0P/6zKVbuLREiBAahxZnYB2kd
X-Gm-Gg: AZFdTZePszdaKKuKa1pCVLAa2Ws/fAOqncqe8FcSHB8abTdo4PMYVIyfI70QJqy5tv1
 LLccK1DVKElPYCtEUlGVPvhX2nHZUg5YN9O8oReyqikg1laZz25Fd2GLnotd5xrOjD/nYf3h8nx
 O8J/wl9SwyWgZRDQ7AELIAEupze2i/3/+PyKbp/9Gf09wrzdFhakbWON5EcECLfMfSg/qaEEdxT
 IdtoAgvaihiKVFnswWlNtB6dsfb4RN99Ux1njfZaIgX01OsVXAahyssNH9w8iqz3+c6p5HarTl1
 xyWczjc55Vukfi+M4WJdvscvKupSk+QZGw/BKNs28Ry0XNJsDxwXcYDf3xcpyRpH83TLGF3WlUW
 keL4wOaCX+E/w5OotQZzKJ3eDfafOA9AN1shO8Y5mrwj/zXJJn8lAQ26WWJlwZbnu5Is8pC9Wrl
 3R7uWiBYchDPOsYLnmJ7FNskVbWai9tluQ8XFY9A+Q+kBFbB3FZXAJ41A3CNJZVinU4J9sOLBR6
 hnYGi1hBLgiw351Qe2AFzQpZZNrmbeKO/5UUFGIdpQpD2cXF1psCsYeJct6XjxQ1UU28YHqTzEg
 Or/ELmbvLVaMEXGetrBpv4cjOl3NlQMQImjU9UOP4OIkdgNI/COjGEH8+mEkeSWyPyG1GHSgQ2Q
 =
X-Received: by 2002:a17:90b:4f87:b0:3ac:3cdc:49c3 with SMTP id
 98e67ed59e1d1-3b95e58d9c9mr4965083a91.21.1797601454655; 
 Fri, 18 Dec 2026 05:44:14 -0800 (PST)
Received: from localhost.localdomain ([2406:da1e:b54:9800:fc97:524d:6edf:6a7c])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce3da80d89dsm9595931a12.4.2026.12.18.05.44.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 05:44:14 -0800 (PST)
Date: Fri, 18 Dec 2026 21:44:03 +0800
From: Jianhua Lu <lujianhua000@gmail.com>
To: zeshimengxin71453@gmail.com
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Subject: Re: [PATCH v2] drm/panel: nt36523: round up Xiaomi Mi Pad 5 Pro 120
 Hz pixel clock
Message-ID: <ayU4o1bXlH56SOM-@localhost.localdomain>
References: <20261218-nt36523-elish-clock-v2-1-76fba4ca4a74@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-nt36523-elish-clock-v2-1-76fba4ca4a74@gmail.com>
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 06:21:20PM +0800, Jialin Yang via B4 Relay wrote:
> From: Jialin Yang <zeshimengxin71453@gmail.com>
> 

Reviewed-by: Jianhua Lu <lujianhua000@gmail.com>
