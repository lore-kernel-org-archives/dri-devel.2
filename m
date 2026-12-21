Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6FDE606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 06:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WiLVaxc4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3565510E06C;
	Mon, 21 Dec 2026 06:38:32 +0000 (UTC)
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com
 [209.85.216.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1097110E06C
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 06:38:26 +0000 (UTC)
Received: by mail-pj1-f42.google.com with SMTP id
 98e67ed59e1d1-3b5e015ce05so2533958a91.0
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 22:38:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1797835105; x=1798439905; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yGLoixP7tHmVVpRae8SKg2QNGnyxorn5hhfRxl2634c=;
 b=WiLVaxc4ZmX2CtIqEPxnpLn+D6/6ecX675Q+N/vq3azDOq5lfcn3lMQh0+NaBv2V67
 7Zcs/bksqDeRYbuMb1XjodL5kgoDXQnM6fLivuVy9j6UKTixSdp+pvezEYRb7sIiZgYU
 V6bat14qQrMVygOpTc/ZFkd3Sf2U+lHz7jIzCOJTUmj4tDywk/t41Ir+l5Z03+WNdiXK
 gAtaEh0hvY409y09646/9XqL24DbPOqaOAvF+mo8jAz7nno5aDWZjv9D2qGJQK2JkvFp
 0WmVU3Owbiu7wdpEzfvVw2Jx098XV2CdPDwr7WkbW4q+WKNELT9DaKDeMQHglvHIKME0
 v2Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797835105; x=1798439905;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yGLoixP7tHmVVpRae8SKg2QNGnyxorn5hhfRxl2634c=;
 b=KtMURoA949FbAiSxH9yZ+6DpLbVvPu3Eb8PxQwWk6Rv8kLHOHiowEK1O72dfU5/wka
 E160kCX/MH15wJX/kp3YWyF/X3i3e7XDXlgcAlZgKCOd15MuOcPGf+jl2SWWBxpIWEFE
 yYMsqFj0JW49VIiaeP2Q5OpZC/kw81rjVdQk3hgWlN8JcoYTPc2iJ0ZhTQ0Jzp/ZeGnn
 y1KJVud7ek9OzEqMFTN+rtba89/y6GXIq/y6zS7KyrCURSo2qGYmV/fMZSjmeQ43BxIs
 3JJzuXROVzGk3hzjZ6IRZ3IjufaVm4zNNwYnA2od/FtN0GeDSxFbr9CTin5yM1LHodbT
 H+Ow==
X-Forwarded-Encrypted: i=1;
 AL+hErHbFM5A0Mz0s/XvHgBC6Kc6QMgWykGk6chUsfsxXXqV2WPNmRMVnbZQzo6nlTgqC74/xr9FkisAyfg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE3UnFAsy4MeqzGlDzv13KY0BxlLvpEqzndufndGRFiGaCKzYBp
 CRrRrhL67Ym8dehy/wwHeL96tGubzk+VMQpri0fWcNr+NRVFqsJyBLTyd8lOKzy8OWg=
X-Gm-Gg: AZFdTZemUQvsQOXsSMKQEME13FDcT87EybWnmytGHb/4NC7DajIq6JDlfhz3i0ZttRU
 pCLkQoK8nwRsho0dpbTmDechBHTCfRLU8PU95akmIQ5MMNlFO6bwf/1gpscYus/mfwQc4ODql/8
 GJHc8RrTBgOZz78vlq3I/BAv3vqMXg3fFXiSHz/KGWm1i2J7/+RRuuM4/bUxgLZmBRYfEs0q19O
 i/m2u5KFIohPCdOtxFgmA2xLr0+KTrFuUC2Ksox+67nLcydZW7CCroVMRY/RAe4nhhdIrbTgCz+
 8h3TLba0IfWyHIGs5XvsqdTWYdDuQW8PshTCemEA8MYHZSA+YkQfzyYatQjEnSb2jBwNoMBEdsL
 s2sWgHPoxaJ5w4ghrgzDJjfW2NDkzDLu9KTPjrBed8UdcsyS1PXV2oYYcuMYH5t/+bti9n3Odc0
 7xvp0dgfLzMs2GPXq6F7n0YfnLrpAF8um8kLrl8IwCynWGjSEMsFSy+MenEW9dyg4fKh1V6No6j
 4dRxi5qXqsVOaI0vPrPCjbMUtBynY891tqJo7isMSCvRj2OkZZwSKS+SiWsv2IfsK6rpzXVeXgv
 YaA3kMQxTAshx8o/nyziVIGeKatpqJX0viPGJKkuu9JNY5z1z3+7IoSBwhiNJALqlhpsXYVzXE+
 LehB/mLfjOw==
X-Received: by 2002:a17:90b:4a81:b0:3bb:a3ae:9d27 with SMTP id
 98e67ed59e1d1-3bba3aea1ddmr41057a91.41.1797835105456; 
 Sun, 20 Dec 2026 22:38:25 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9c5242847sm7586529a91.9.2026.12.20.22.38.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 22:38:25 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: ville.syrjala@linux.intel.com,
	sashiko-bot@kernel.org
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, cengjianeng@huaqin.corp-partner.google.com
Subject: Re: [PATCH v6 1/2] drm/edid: prefer the highest vrefresh native mode
 for adaptive sync panels
Date: Mon, 21 Dec 2026 14:38:17 +0800
Message-Id: <20261221063817.2090339-1-cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-281011@kernel.org>
References: <4361f6687ba52b1ec248eff891417c957290062b.1797832747.git.cengjianeng@huaqin.corp-partner.google.com>
 <sashiko-outbox-281011@kernel.org>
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sashiko,

Thanks for the review of v6 1/2. Both findings are valid, fixed as below:

1. [Medium] edid_prefer_displayid_mode() scans non-descriptor modes:
   Fixed. The scan over probed_modes in the !preferred_mode path is
   removed; honouring a valid DisplayID preferred flag is all that
   function does now. The promotion of the highest refresh rate mode of
   the preferred resolution is instead done by a second
   edid_fixup_preferred_max_vrefresh() pass in
   _drm_edid_connector_add_modes(), restricted to the modes added by
   add_displayid_detailed_modes() (the function now takes the first
   candidate mode and walks list_for_each_entry_from()). A CVT,
   standard, established or CEA mode can therefore never be promoted to
   the preferred mode.

2. [Medium] Invalid preferred mode short-circuits
   edid_prefer_displayid_mode(): Fixed. When the current preferred mode
   does not pass mode_is_valid_timing(), its preferred flag is now
   cleared and moved to an incoming valid DisplayID preferred mode, so
   at most one usable preferred mode remains and subsequent DisplayID
   timings are no longer short-circuited. The dead
   mode_is_valid_timing(preferred_mode) check in the normal path was
   removed accordingly. The same invalid preferred mode is also skipped
   by the new DisplayID fixup pass (mode_is_valid_timing() check on the
   preferred mode), so an invalid base block timing can not block the
   promotion either. Modes still in probed_modes when a driver reads
   them before basic validation are pruned by drm_mode_prune_invalid()
   as before.

Updated patches follow.

Best regards,
Jianeng Ceng
