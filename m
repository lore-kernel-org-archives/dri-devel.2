Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84381606A6B5
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 07:29:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y/u9VYim
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CF00910E171;
	Fri, 18 Dec 2026 07:29:14 +0000 (UTC)
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com
 [209.85.221.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B1CEB10E171
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 07:29:08 +0000 (UTC)
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4c8fef0a906so947743f8f.1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 23:29:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797578947; x=1798183747; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=LrOgVgoxFA0r65IS6982tSoTF4fW7SWBmXP0rXosxkM=;
 b=Y/u9VYimohOENhzRs1fxhqUZA3lTTRgwfjlfk2GDEr6srRZ+5S7E4pikf85+FROB9t
 sHxRs6btNNhpVOhuHXVLL1vosdqx6nxDHscgWZ7mCBYrAyBjwr8JDxvhGW9nvpYbFAkQ
 zJfVhsRwa4EAmtykju67WbTMqzgMYg7k/pmfoTDirGzm0/Y4UjUZZ65ky3DSJuLkDwSk
 pREH3ReBVKE5OoQx6t9kse+17UO39zVdLkMEk5k9eImzWBHny5U2O3zQtT3BlW3kZBuz
 V6prKOqA+trsrVN9UQCg4sTAayv2wLALhiU/kPY3TEO1MdZ9Cz3/xwLVJdtoxnGQioAH
 HXoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797578947; x=1798183747;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=LrOgVgoxFA0r65IS6982tSoTF4fW7SWBmXP0rXosxkM=;
 b=J6kuPHyvdUCHHnZjsyKAlD9Se9Qwn7YNz2Gp2P1T9wsEDEQJPPIAXIPo8RgGoi+4dk
 Ky+BMeixsO80Ud2CtNNcNTmf8PPNc11T/F6UZPhFsKlKWDdDv0h0pRU1o7fbNBpcoJeD
 ZEc+wNJmkgWUd6NfxNDrDlr3IYLCl6bc9Js4et/9l90Kd+kpYqyoAt6UzuSFnji54tm+
 kT23xQI+9VB/LRp000wPa/7PI2AG/ssQnf0qqkMxBqAf8o8QuF5Mifqky4uFUpMi9RVl
 7p1Rz0DP4FKbSarC1mpW3Vx2izrDeSGl+UcvmPLfw3AJJQvFsK3xReefWvxzUzqWOnQb
 K1Og==
X-Forwarded-Encrypted: i=1;
 AL+hErHCejM+LTU9w9vZf4g8hTMdB0mMDaY0gSxiYJSoliqHyZxeoecXPAJPxNNFiHUU6ZR5DH0vE5Neo/k=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF/Znf4cjrmirQCfUpzkXmX3QDQyROSUpurFPMX7q6e2qlkfGER
 LFBAR/S0GxiBn72IoYluvJP5VbAJVEP2qGXBcDGzpEwVgrPIjP4YXX7k
X-Gm-Gg: AZFdTZfqzXkrr+fo0y0mOZPLjROq1yOkCFCqDO+hCjMkFiMZKCld7EGJLeh/hyENnSb
 L9yfSj4kRb3qW/z+77rlWbIRmLFyUE/rM1C4WugMPhG1t/eyHU4J/cR9D9KMHyXjrgKhC4jaM+R
 wVMdy2FUHluo1e+Z6cv6OQfGL92r5x6u1mOW/dw0fwgsawGfccd4is+o/xoxgUw7iUhOcnBTaFc
 7BLddO+UfLvyLTQ118FqJzSFbIO99wM87Lk7dSRV62VaoXZqTZGqS9JMaEtGuFxl9yoV/T/GVOq
 okoUAmdAa4DELaNmmMBnYOYEhdRIzFbzMnT/rIybM58qJ9iSpbf4ontFp/Cep+tD+F+ezPpK7KL
 V0gJZ8PYFR3zFXQ6wpSYmob5wyFblQnOReCe+NfoaNiRC5kQ+3iEX7d1MgIG8nWw/3g14idS3dN
 pUinFidfv5xijcDTBJiOFZlvv32s9jYGoeralVFAXOULgG2FhQY0SFu0hyHH7qXI/mhlDWDirB9
 ZpolYtvOd8Z/HVH5eMOjniXaOIfPkvIYzJ+REQTFe/zZVEFv8zp2hXwpxKv3RstkO5P1xHmaFiX
 Vog1bIo7oMNRiAFhzBnrq7Oej1zmftH5UEbplfPYZ0Hu7xp/XtoHliA67DSBZFHbJZ5iF7iNkog
 =
X-Received: by 2002:a05:6000:420d:b0:4ec:5562:2025 with SMTP id
 ffacd0b85a97d-4ec55622139mr7049522f8f.44.1797578946794; 
 Thu, 17 Dec 2026 23:29:06 -0800 (PST)
Received: from ArchOarora ([95.179.249.152]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c32805bsm17315382f8f.41.2026.12.17.23.29.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 23:29:06 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Matheus Alves de Almeida <matheus.aalmeida@inf.ufrgs.br>
Cc: Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/5] drm/vkms: support more formats and fix RGB565
 regression
Date: Fri, 18 Dec 2026 08:28:59 +0100
Message-ID: <ayTgs8MUHsUdARf5@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260928005301.367977-1-matheus.aalmeida@inf.ufrgs.br>
References: <20260928005301.367977-1-matheus.aalmeida@inf.ufrgs.br>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Sep 27, 2026 at 09:52:56PM -0300, Matheus Alves de Almeida wrote:
> Hi,
> 
> This series adds support for RGB332, BGR233 and BGR565 writeback. This
> is done with new helpers added to make conversion easier. It also fixes
> a regression in the RGB565 write conversion.
> 
> The argb_u16_to_RGB565() code currently truncates the resulting
> channels. This behavior was originally fixed by commit
> ab87f558dcfb ("drm/vkms: Fix RGB565 pixel conversion"),
> but the fix was lost during a refactor in commit
> cc4fd2934d41 ("drm/vkms: Isolate writeback pixel conversion functions").
> The rounding behavior has been restored using the new 
> argb_u16_to_channels() helper.
> 
> Matheus Alves de Almeida (5):
>   drm/vkms: make argb_u16_to_RGB565 round resulting values
>   drm/vkms: support BGR565 writeback
>   drm/vkms: add a helper for channel to argb_u16 conversion
>   drm/vkms: add support for RGB332
>   drm/vkms: add support for BGR233
> 
>  drivers/gpu/drm/vkms/vkms_formats.c   | 136 ++++++++++++++++++++------
>  drivers/gpu/drm/vkms/vkms_plane.c     |   2 +
>  drivers/gpu/drm/vkms/vkms_writeback.c |   5 +-
>  3 files changed, 112 insertions(+), 31 deletions(-)
> 
> -- 
> 2.43.0
> 

Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
