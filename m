Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA339606A330
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=soTL/fBr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 306D410FCBC;
	Tue,  8 Dec 2026 16:38:32 +0000 (UTC)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com
 [209.85.128.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E665F10FD0F
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 16:38:20 +0000 (UTC)
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bb69f5b161so29876045e9.0
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 08:38:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796747899; x=1797352699; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WAyhgOiEg47yZkQ+lklA7rpbL0IGBrQXrOvj4lW6Bic=;
 b=soTL/fBra1Otvav2X5xRS+ZGjUs9JiD7YplC/ridHf1LpYiNwqd+2nqjPRf27fK19N
 K/G+9ZhREzKjd5RDENFy2trZIbJDQFtQEJCFZiK4idSQSj9s9t0WxbsGoHfPZGX1W7N1
 hqNtd5YcFMc8lmqc2XRGCr99rINBEnwoJDgf0sJJ/m6CG42TAlY2OEzVg27AF60eoqph
 lC1Owipewj2s9Rn0h0lb7Al6raC+GW5DLKp1Zsjo+EDVMOxc8Gt23Ggfp3+qB9J+Mayc
 eNLc/uM0VCJhr/YsGZClG4m1caNBQeEIJ3brRL6NbBfkSSXf4mFnieyjq5itPhxxq2ef
 Ak3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796747899; x=1797352699;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WAyhgOiEg47yZkQ+lklA7rpbL0IGBrQXrOvj4lW6Bic=;
 b=Zm9Z5HmLt4QimDzC8xfQbX43LdvHVSk5mBNbKuNP3NKhWiF++cMCKmBLXT1e1yxrp8
 3Mk8roAdMRKWVKs6qLCZYjp/lsRrjenazAH60O7GZj7DlW8qoQk0/SRYaMsA/5GNBNdB
 LQivCmcG/DbERkFeG6VNIwmWVH94Pr0QaEz57dgK6CUVxhyHwsqDzlwFRGR74tqBxLBs
 KyWUvfzclRjyNsBnkpMhyjiKE16TC8UWWheFe21z7PMdsgl3/nSArk52+/Juj8ccMiB0
 19PebE3RtZ4pbjA6ef0ZoUXxzieVhIUZDkpB4OKJlRNkqUwfJ8vnELaBPbaFBDzobUTx
 pjMw==
X-Gm-Message-State: APuU4Z942Mb+PWh3KwZgmwT5qh9FewkVOk4QWbe5WXLQP4uAyRiUv9Kq
 hsq+d7iNANE1Rxx/m9i9eGxmHfTO8LVVyT6oZTr3JPKqvRIyvNtg2A0PGQWtSp7cklM=
X-Gm-Gg: AZFdTZfYyoL75PuGQm8L12gqPF3333lx+PjGbnSl9SqTE6Z8WpV+Kj3Qvssiih+r0lW
 3xGnidLvG/mcHbfbfomk7p4RlDdG/m4t8usoLBu0WtQt1Fc8/QytFcX7XvT2kiyGB+eYth3UqEj
 pdjn7VxjTkqsLKfzq6qIsdgKh3uB9YtpPWP7tUJx5d2l5IEsIu+dArybEHQk9CN4A9iwLy0i722
 83OGggkdV+cClc5aHO5I/8AiMel0VpuUw0wfRbXvzU8L6qLfqVVkp07nJwcAk6fZcVx1uz21A3F
 ob8n1XA8V+sZcif/5IAF/WNTFTJ5uenoht6A4We3kLzYIzLqPNLUfE1KJPx7mAbRcz9i+zy/g+X
 LMKx+d9W5TYqjz8P0khHIJcOsNbVFPUW7IuFjbzrJ+xRYdahK4PtyPdR0qh4+avKyCnrABleACg
 +BUesjqT4NWf5BhrgjEKn+8PCpF6jIyt0aiI8YJdBl5Vvo2qagKdqR21VdxUer5bkKTs9V9jQkm
 lnIeiQRtmzGixf+6FrmXCwfOquv9q5vc8GZoBhtcgyhXKjv7PmXSrCbhUhUhVHA4oZqemXsP55/
 3fqNvlZ1Q5l9DfU051Zvd5z2ZrVE2ytShTn/keIyUtfYkWbxQW4=
X-Received: by 2002:a05:600c:3e17:b0:4bb:a5f1:fc5f with SMTP id
 5b1f17b1804b1-4bbeb8bc173mr280302565e9.26.1796747899053; 
 Tue, 08 Dec 2026 08:38:19 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06bd2e70sm82805995e9.8.2026.12.08.08.38.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 08:38:18 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Maxime Jourdan <mjourdan@baylibre.com>, 
 Chris Wilson <chris@chris-wilson.co.uk>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>, 
 Guillaume La Roque <glaroque@baylibre.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org
In-Reply-To: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
References: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
Subject: Re: [PATCH v5 00/11] drm/meson: add a second RGB plane on G12A
Message-Id: <179674789832.2690485.16925213949889021712.b4-ty@b4>
Date: Tue, 08 Dec 2026 17:38:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Mon, 07 Dec 2026 17:10:44 +0100, Guillaume La Roque wrote:
> VD1 only accepts YUV buffers. Add OSD2 as a second RGB plane on G12A,
> G12B and SM1.
> 
> OSD2 supports linear 32-bit RGB buffers, alpha blending and clipping.
> Scaling, AFBC and interlaced output are not supported.
> 
> Tested on VIM3 with modetest and atomic KMS tests: 1080p, 720p, clipping,
> framebuffer offsets, alpha and enable/disable cycles. Canvas pitch limits
> and devices-only suspend/resume also pass. On v2, a green 100x100 OSD2
> plane at (1000,600) was checked against a border drawn by the primary
> plane.
> 
> [...]

Thanks, Applied to https://gitlab.freedesktop.org/drm/misc/kernel.git (drm-misc-next)

[01/11] drm/meson: honor framebuffer offsets for the primary plane
        https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/73a6f441e946b586dbe9862896f5575ddcf601f5
[02/11] drm/meson: isolate primary plane scaler setup
        https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/929ee42f26ced226416456e10e649759e687d577
[03/11] drm/meson: keep RGB scanout state per OSD
        https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/f73d19c83a67eda148846c75814fcaa28256a80e
[04/11] drm/meson: parameterize the G12A OSD color matrix setup
        https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/bbca4ffeaa05994d1091c7970125dd0d2a2c07b9
[05/11] drm/meson: handle primary plane zpos allocation failure
        https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/e3e6d94ed89f061eb589d862bf417019c5611082
[06/11] drm/meson: select RGB plane registers by OSD index
        https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/81033b5f59b47d7f57a1c6a7b62d76f3edeaf3c0
[07/11] drm/meson: serialize OSD state updates with the IRQ
        https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/28eb538a479aa18706aa7e773a143615c934dce8
[08/11] drm/meson: publish pending plane updates with the flip event
        https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/031cb26cef4940867b5fa0b6a7c08504084bb0d0
[09/11] drm/meson: release canvas slots after stopping scanout
        https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/8ec4b29ea6f1031df1a5c19c5859f9dc852e4fc2
[10/11] drm/rect: avoid overflow when clipping distant rectangles
        https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/423ff7801bfe7287caed7bee3e1df559497a58a3
[11/11] drm/meson: add a linear RGB overlay on G12A OSD2
        https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/1fc19b0580073a577dd996939b57365958ce7354

-- 
Neil

