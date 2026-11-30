Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 407B2606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BbUPwcQt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A088D10E1BD;
	Mon, 30 Nov 2026 08:51:20 +0000 (UTC)
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E879510EDBB
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:51:13 +0000 (UTC)
Received: by mail-dl1-f45.google.com with SMTP id
 a92af1059eb24-1b563e32936so5708896c88.1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 00:51:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796028673; x=1796633473; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=L2MXZRGSXMcxPplx57iuzh2XgbKwMLoVpRSaWcT/AbQ=;
 b=BbUPwcQtLTsOMcXulzb7KCqHBF3R2Lx8Fup2PO1mS0EjoSYshrxRuPqHcy0Vp7vceg
 esG8ba3cPa5Cgt1Ld2lcw2eG9rijYFbxsngjDOw/ue+54nPpReFTM3WkpyadBqYwcyYg
 mNUNFcyODZIaO6QAIdHFFWdyIs1gWFtca0wcTyM2ozMNWU7FXD60xZ9H1+8l91R1RYCE
 EaAD/8uPJAl0VAMP7yLprqvb8lpu+yk13d504jreaDV+6T7YvAsIh9Pl3OqbYZbN0P67
 CfxO//nvA7m5gFUKqlsOmx+gsz0ZXiIsi160KmQ5q8V6txQ2UO4/LEZVa6JazTb92tow
 wFYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796028673; x=1796633473;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=L2MXZRGSXMcxPplx57iuzh2XgbKwMLoVpRSaWcT/AbQ=;
 b=q11dgKWNRZNJyvRTjvuppxb3elH7kqz5Vn11DIYXi4LIrQpHt2hy3T5XXlMm2O53b1
 qoMOMj2NahwZ/8hJv7qzdjgVI8IS4jpFADxOeLFMc9wBUs/qecN0Iaw14wmdjzFCmEQq
 0Pa4d4B1xN1yDb9dD4e7HTcdl/maTMkiL0y4gL5Os/MbQwTVOP+UQfIoxl9N2cxIPyAU
 B1J493W+XfuZ/5uEaKL/Zcb/kWsMLC1nYf4idzEIeNEw6m9vNqndUF1HOxYZPOUZGV6G
 Q4P9HwvaQdsNruvqh2A1P4tqlQV/xqtQgr7hN1epeYsSW7nwDY7s0/FVVklLbdfR12Ku
 uraw==
X-Forwarded-Encrypted: i=1;
 AL+hErEiKRoCQqJt03gq/CYGW7uD8ddvOpzVqzd4KXbfTfxaffGBV2B3Sked0/tb3wijy8mAvvmNIZG+5hg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+0SmNB+qkJf1KCXifWiaI6P9DwPDr8G+kFAzSHql5jywXIo4S4
 8I+22n2U+QfMCf40E5TXS4isviQc1XF49M1ZMX7B09hiVkREifLHKwY=
X-Gm-Gg: AZFdTZctRimCdjzEGgj5dzOpMVuxTyRHEBykpNlXY4y9iBchVa6/f2OWEjBBwMt3MGM
 GkmqYeyI38RVgkwAWHfQPgWw9kEpU+xN1t7Wx3msPC8fBZtrgjhLFRCBoGFdsayWu2ZtlMYdXu+
 YZKLDaRQtwDubDdFRFnyKBwjvcf9GN9qGMqaRqvpvPGeKw1r4SPds0Xdwqr0BGh6N4cWKVjyMhM
 O0QBtzp2ME/aaH6BX3h6rr4VGLgd3x3c9Kj7UfNiLXNV18ZD9q6CNK1AhKzjKZSAcXR+OeD04rb
 ceIRtyxv0FOJRgGlgcTGKH3VJnYNnr+kFzh+VQ/9BT43VHn4aVufTXJ+mqe3REt3JSWpVR5en6l
 RTtGQANbJRWbkLP02Gbrt87v8I5LFN3zhUHh2jkjoc/LaaVTrXW8XjqM4ACsRqVXZiSGRielppJ
 LBIUoMRjdbhekNlmt9h458kzvbVqRJd8t5OJzy/WaQ2ogZOhtTjgfZ4KI4C391Y4PlD7EzGg/nK
 Upmzgw/EEPRqASYzX9VZwbfkLqPomDTuVPSdqyoL+F8yImAZ1qv8FY0TaQY2xVoaE+Whe4s6sbc
 /N1fD3CeSxxcZFokaGtmNswu8+s0zx+sjc/q0KX55EJivkr12bYln8yKzKMpg6d4oNOTVLJYELb
 SYj3UAUTV5Q==
X-Received: by 2002:a05:7300:c00e:20b0:386:c3ab:ab7d with SMTP id
 5a478bee46e88-386c3abaf3dmr4503551eec.3.1796028672778; 
 Mon, 30 Nov 2026 00:51:12 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([106.221.64.11])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38566cd46c5sm122418163eec.11.2026.11.30.00.51.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 00:51:12 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: atharvatiwarilinuxdev@gmail.com
Cc: airlied@gmail.com, alexander.deucher@amd.com,
 amd-gfx@lists.freedesktop.org, christian.koenig@amd.com, dev@deq.rocks,
 diainquiries@protonmail.com, dri-devel@lists.freedesktop.org,
 ed@aicharmers.com, harry.wentland@amd.com, linux-kernel@vger.kernel.org,
 simona@ffwll.ch, siqueira@igalia.com, sunpeng.li@amd.com
Subject: Re: [PATCH v3] drm/amd/amdgpu: Add 5K Support for iMac20, 1 and iMac20,
 2
Date: Mon, 30 Nov 2026 03:51:02 -0500
Message-ID: <20261130085102.1205-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261123102740.1389-1-atharvatiwarilinuxdev@gmail.com>
References: <20261123102740.1389-1-atharvatiwarilinuxdev@gmail.com>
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
X-Spam-Status: No, score=-3.5 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Can I get an update on this, please?

Thanks,
Atharva
