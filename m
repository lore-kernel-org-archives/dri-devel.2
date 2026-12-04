Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D668606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:47:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EkQfzutI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B548F10FC4D;
	Tue,  8 Dec 2026 15:44:33 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 29F3910E89E
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 15:32:39 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4b467581b98so8835855e9.0
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 07:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796398357; x=1797003157; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WVyonaXWef6MUMcgddVOvAsBogaTwvNGXt4WKRgnREs=;
 b=EkQfzutIHMOLUu75ZgpjBOYoVVU/i4pNFPixvPcjMFMi78vjwSDuZkTe8ZrwpsmfBG
 O6yRcMQlPVZVWmyVpjFcSPXjZU/rQ93Btkkkz/Ew/qXqzLFYdqFiFX3aRMJt9dy+QW0W
 v6kkh+t8kznjB8dJLQTsujenfLAei0aLAZaM5iFc3t3cSHBcZzyz/8M6Ke0KMMkGUxhF
 avdYofEaIiv/4v3whowpLopW5WLWk9YRJlIIoIs8wAHQsI/EP8QvOG7SY1O+5eXZc+L1
 gSB1zOSX6mYGY4V9b4FXZDE+sTZjUanxPHHJL1dPcYc8d0p6mWFCeLskzaSWzCcAR2xp
 Mohg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796398357; x=1797003157;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=WVyonaXWef6MUMcgddVOvAsBogaTwvNGXt4WKRgnREs=;
 b=qSkGoG8TOwc0lQu0GsAWtRsfmFNcoGYr+sZp/la6A7Jb8p0AVgHw1sFJKZ4hG/pmub
 tOncHT5GJDaNHFyy+ii9JmF5XOdcgtUA4UYl24mro0G9sfngeqYE9QSNYkTlnaxkOetO
 T6Wv3ygkzdb5dUmBlBsjbF6brP5v6zFskVQJLY6xJahtTl3ivTqCT6lSolBfPLASB4Gq
 67tzfs9guD+9GPbHY5OiwjWUuEXSACq3I3tr9dvMecRQYsm4SQCd4Di+x/MG8RUc6hJT
 OcNz1TAWwVEisXLdmmfT+HMOX/J6TNCNDMa0JNGN9DDOR6jINiE4FgVqvBHgQK02+a34
 PLxQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG4YpkTuTHsmF/i2LogyeeosOiVF1tCjvs6bmErZY7rC3ocKzVbGFQBgUF6wn8lwXfn0XgQbdsBv4E=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/8NlFD14yhzHkjMzNpdJwAEuybWNwh75zPs1Tjeo+j0P6sB7BB
 fjQLjmdrXlJkAyzEa78cSKxzZHYnXe0GksgjhX4jMnLB1o7aonw2LvU=
X-Gm-Gg: AZFdTZcyIFWYGRzRCec8vfjt9DDsctHQekFHPpNB1jLW5UCN/JtRdh5ZglbS810A5qL
 YGs0OuFQjk34F91kHPEBRLqKI9xqO6naJLDZzeDCKc+Wn2FaYs/+Mj7Vp/p50M0+dF1AfreyhQt
 em2J7gSiM+3L8O2Eui7iq88XltDQo+/BmgCgKhVrnd5C8FFS7YanPWwHbkl83YrJdk87NfoOSgq
 +OMUZnRp5lCtLFPPExq2O480PN3TZPXPVkmlfUeN1N74ZLwCOwCbeMyMWUaPtYVwXcibEOVShfy
 g6zfXl4iR9lJvUiGxqX5bF1fT+6aA9P88OyHDA9pDCIShKzxu7CRqm8oliTudQf14TKVFs5JAWf
 y33tuyJ20IfLSxR8nSZ0bzb/52vNCh+G8H52gDLhWOjflH5DR9F/lvpSzX0gpujoVb9HFeo/x1+
 +YvSfL31NLg7KkVWD6VTGWtBVO97etiG7B+VS3q183xgEULWIDEoe5YrdUEWeSZSBoE4Cy3k2sp
 CdNdwgl29uLkubgdZSvDhiPU80lZ+KsoqCXw5hU+8+tNwI9OvclsBtYQvwss92RRWVkm3ad6/ZK
 ZLjB8EnuQt3O8o4zU3TnKZ1iKB5necpXCXbQ83YIGF5jV6YipDjblfIe7kwPMfKEK4RYbLwAuYJ
 Q2SsyQWoR9jZWiXyb
X-Received: by 2002:a05:600c:4595:b0:4bb:6a5a:783d with SMTP id
 5b1f17b1804b1-4bbeb8e9c5emr42962115e9.18.1796398357232; 
 Fri, 04 Dec 2026 07:32:37 -0800 (PST)
Received: from localhost.localdomain ([151.57.49.230])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea2acc6esm65722055e9.14.2026.12.04.07.32.34
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 04 Dec 2026 07:32:36 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Robin Murphy <robin.murphy@arm.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Sandy Huang <hjc@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>,
 Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jiaxing Hu <gahing@gahingwoo.com>,
 iommu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [RFC PATCH v2 3/3] drm/rockchip: Map the reserved regions 1:1 in
 the DRM IOMMU domain
Date: Fri,  4 Dec 2026 16:32:26 +0100
Message-ID: <20261204153227.7794-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <f32c3bfc-366d-43e2-926d-8bb6366ba929@arm.com>
References: <f32c3bfc-366d-43e2-926d-8bb6366ba929@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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

Hi Robin,

On 2026-12-04 12:00, Robin Murphy wrote:
> If you reach the point of creating private abstractions of entire
> IOMMU API concepts inside a DRM driver, you should probably stop and
> think "Why aren't other drivers doing this?"

Thank you. That was blunt, and it was right. I went and looked: no
driver outside drivers/iommu walks the reserved regions the way my
patch does.

I am withdrawing the series.

The driver already does the standard takeover. I think the real gap
is smaller: the VOP2 is not stopped before it is attached to the
IOMMU domain, while the older VOP driver resets itself first. I will
look at that instead, and only send something if it removes the
faults on my board.

Thanks,
Francesco
