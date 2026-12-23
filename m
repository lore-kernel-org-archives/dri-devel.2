Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA75D606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GErlPlS9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B64BA10EECC;
	Fri, 25 Dec 2026 09:33:23 +0000 (UTC)
Received: from mail-dl2-f9.google.com (mail-dl2-f9.google.com [74.125.229.137])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 56FF210EFC9
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:05:32 +0000 (UTC)
Received: by mail-dl2-f9.google.com with SMTP id
 a92af1059eb24-1b56ef9fef7so89288c88.0
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 04:05:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798027531; x=1798632331; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EVpFw4RzKUWaFCPwcBiiQopoZTIu3OkRT3e5fXxFNpY=;
 b=GErlPlS9pGG2WvnpVPwIT2L2DUmO4p2ql4PxWOYNS79UtqCpKFtn+HeveDjBlva+Jb
 p4Ond3I93b8/9GfDwdPxR5CjFgxrlOqA5VTdmSAbdH0sUx/QNf6jPBsVwZBIWZP3sRa7
 zOJu+Ypg3a25O1Tgy6SZVZpqiLflyLxNLN8l+YtQB/TB/gs/lYiN664oz5tn88abonwC
 Ucy57vzBcfyTISsT/OTRFIs0DBdz6hBtCwoKTCSB6IdZSuxfWhk3PkRtogfz30DXyRZW
 PYqONPe6wC5Z3fdoRG+y6G2QZdp/HP1gKaxASBXAsYwHg6tXa1TVHZOkjeFhqP2zNYiL
 EopA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798027531; x=1798632331;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=EVpFw4RzKUWaFCPwcBiiQopoZTIu3OkRT3e5fXxFNpY=;
 b=ZNQO9dTg5vhPo3wvFcsgmO76E6XkpoPdC4lGSyxHlMVHKO52JRTsT3QVSUcBSqsR/f
 GcQBKFc/nHYlozhVF0JoAyLF382hUOvSIQDLPUDy//YsurwTF7hkPAoeYWaaegdEDL18
 kfhES+Tc04H4v0lUxppcJUA0qgmXluj/S/YisTgIB/55bfPxCaHbXhTAjyyNcAKWcZ8F
 J/VbyFadNJ7eC3e/G0EupSOpLTlGQBcfmm4wcFFwjjsyuUdZPtTrSTaBqnd8RKPVq9mC
 bE/b6VzxTx5nM5+iPCfOoQAxFxMw3f1lNTjNppc5P82ffwyj7wIXlv+woxoVb/WnJfHx
 H0sQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG09AVojnLCTju9+C0R7tPb9jz35ECalqUxL3xts814kBKUK9iuUJuFQxNygIaWoenfrxycAjClbbY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEQvcuRTpKSziFOT2uTC+eR/G7gA8Qhqowczv78SkNcffAai9Hw
 GtPmbkgqLRAuQZFX2935qzTluasqgjefNixaFAt8wacfaLA9B5QHz5U=
X-Gm-Gg: AZFdTZeP5YoaFAaGGjwAoq4lk89IAyfZsKW+AJ+ajkPLWbqv+Hug92SmoDxC1Hh/jqf
 9X6GGDFk0AjdBKjV/F6iLiZnIDU1hBzLConhWn+FAPu79gO8LisS+0hwGjrZRM+DBJEbEHofFx/
 uH/HYexZ4mvdhtzOfhs+O6hpiuBkJ6RUaGSoibQIm8qRIX+NnZfTsqBCP7vlkG8/IwwxEe27C5C
 jvRm2exS8pYE67hO9B6taQPYd43sDYII98GVP08qF5y184joqvTRLbA8Qti08shlKaWN7SLCxC/
 BPwqwMQ8TRIuP0FVG3rHPDEMLloGJoNtqio6udvQazc7nxmKXuog9mE5v20VQCsdP0vSz2ZICtp
 VTn5FMWgbc6394jUZfZ6xFBlmZ1xMNgRLndLfAOsTnT+Vwhl8TM5oihiImHmLQyi+eY2pJ0rC2t
 ycN0SrE0MaRGYsLzcQYBHpKLvbNA3gAwZp6LoDq/WrA7hocsqzXaaGHuxuHVQojLGw4+B+eirfW
 FG1QAhwg/IlcC5VFyP/5Okq1tjEV+4ZPKljEDFu6rZ4sNCk2fbCc8NTnMtwVAjbh/vTSBCbR4+A
 G6YmLwNojv7fcsAT80zpvqYSV/rOrRMuMpPylM0G5A==
X-Received: by 2002:a05:7022:b14e:20b0:1c4:8fe5:2f1e with SMTP id
 a92af1059eb24-1c9ba53fb8amr4931703c88.6.1798027531408; 
 Wed, 23 Dec 2026 04:05:31 -0800 (PST)
Received: from localhost ([2a09:bac1:3680:40::2a7:62])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c452cdfcaesm31393918c88.2.2026.12.23.04.05.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 04:05:31 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH 4/4] drm/amd/display: Test plane,
 EDID and FRL bandwidth error paths
Date: Wed, 23 Dec 2026 17:34:46 +0530
Message-ID: <20261223120459.253432-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-284761@kernel.org>
References: <20261222175049.1212607-1-muralikrishna2444b@gmail.com>
 <20261222175049.1212607-5-muralikrishna2444b@gmail.com>
 <sashiko-outbox-284761@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:33:16 +0000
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

On Tue, Dec 22, 2026 at 06:03:30PM +0000, sashiko-bot@kernel.org wrote:
> Can installing dm_test_colorop_alloc_fail_ops with NULL init callbacks crash
> a concurrent amdgpu device probe?

Yes. I reproduced it by swapping the ops between the allocation and the
init call. v2 will fill in the init callbacks. A probe running at the same
time can still see the forced allocation failure, but the existing colorop
tests inject failures the same way.

> Also, restoring the ops manually instead of using kunit_add_action_or_reset()
> means an abort or timeout inside amdgpu_dm_plane_init() leaves
> amdgpu_dm_colorop_ops pointing at dm_test_colorop_alloc_fail_ops

Right, v2 will use kunit_add_action_or_reset().

Both only affect the test in patch 4. I'll wait for review of the fixes
before sending v2.
