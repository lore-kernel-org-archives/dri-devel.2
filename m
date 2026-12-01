Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9078606A682
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 04:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hwf0lmQy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3EEF010E193;
	Tue,  1 Dec 2026 04:34:12 +0000 (UTC)
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com
 [209.85.214.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C0F3B10E1A4
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 04:34:06 +0000 (UTC)
Received: by mail-pl1-f178.google.com with SMTP id
 d9443c01a7336-2f04fab527eso84523505ad.0
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 20:34:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796099646; x=1796704446; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=U+7F0NLy15xDmvpVHs5UBA2SbGYS2rL4iDwsgmfj6oI=;
 b=Hwf0lmQy6PJQepfcg0nBLgHCZnMqmOfUIg4GZ6dynNJaKL64sKOT6Xv1Wa6EMGbs+F
 nQf9GY/RHDk+hOG194nh3lm9eepHuFslMZp5CcHDmkvc0qFENc3qz20iZ3Mh+5hyR1Ar
 lNglBN8OaHS/G9Oeur7MfobKKO8ClBUm+do8pi+CPcaA69sBQYEL5TiX2UeVQuVpZfh3
 CdNCqo0Q1XrGWXlzssy2rbsqyj2nXP3uiwLPqXkmi7Pb3IeeT1jByBGe1X7zdr8DIAGK
 WAWOuANWM3/7WtoWSTKt5lJdMW6yWvOieyrRnBtGBBr9zoSDEiCLOS6wxxR2AhafqFtn
 L4Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796099646; x=1796704446;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U+7F0NLy15xDmvpVHs5UBA2SbGYS2rL4iDwsgmfj6oI=;
 b=aRyVMnUSuP7Hr2U2sOO7zagOHCM4e0njbuQVJG7hMbFiXo0zc1vUA49KHXgADa97jA
 8FUzWcv44u/G0EJC7L5lrDplidw6sIKQm5nsoDxB0uBoKHN6UpD9L1CWfUHs+c16irPb
 FiXsjEvgz6z8Q5t1aSqRXBiDXW/6+ExAqCJ4tTC5efk/i2f6oTIiu+4K95o/N4z6gu1B
 ggcTbsapuO7cde6bezbzkF107aodOVampCeQQkeIfopJZht1zgg8iHGbKID5/mUi8Ess
 5mCphwzImPyMT9nn1y/CbNNPGVQMPeZSi/Y5fCaUBJOKcnvEaFN0J6dOn6AtFDlIjMM6
 m3mw==
X-Forwarded-Encrypted: i=1;
 AL+hErEflYrUgiQggOzMf6ywk1mERdnPJ86LfHd1DkUMktD9xuRUwQLxDVzNEvfYrUtQPAmesc7e9M23Ino=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8PAmC9hX/JoXZeeYd7rXkuY1HQkS9VE4kPZKPHB/C3MgwEoVrA
 lBIlF94LOzbCgV6gOmfzyBNzBN/CmaN5GW8LZDPQ7FC23xAUSFdeLisV
X-Gm-Gg: AZFdTZdz+VN5OLXaIL17fInBCxuqwyNAz1edjT6TsjRKAZdJAEYvo4qgHU+vWsZ06it
 RAFR2MUnUifNh5vdzBL+XAk1iL04NYzloNat+B19kOVH13kHhglBikCMd69AsOOqg02Nzb+bI2C
 YJFal2bEIazowhDiXcS1EXnHtOZRmdk8xcH2IRFml31y0Nkl4DBvkX0Hykn5Hsz/dKw5mM8HGlb
 xMk8+v1JXgrwL/7QadhgWR3m/5SSMR3Ddcs3QkKECDFF6qOAycsrvJQssolhA9fmgcepZKYj7m/
 DWtEgIUw/jv0Arhq6dnX7gv/D4oOZMmJhrT559NRN/oipym3eKaLg/7gSIS53tnn5U2ua589e1/
 vKiUBRBR8fMHMiUhlbfPyfRdMyIfgAQqv0u5oXEdrjuEirIkF/jNPISuHIeZ1FGmL/Ts7Z5fObb
 5V8v81uAuH4W7QdJ60GFAWitwyFSJCAKU1ObUR7HYWhk5IvqdVnnaZ4kJBLncmtlyq2IsCebD41
 ekLWqn1EYTJvZd6n7wk00xtffDBURoJhnPhm9w5s/j9wqnwZMCPy5O8YU+Ee1q9Jbz/gIbh9Snh
 9OzqHg42AeE5i4p0HBLucaDAWtsIVk8QxQch9aFxXZ1IrdTMhHuLr72dmzpGybWqkMDwlnjP064
 5JUYP3p/tKXqwjahMX0t3ZjY4vvcDOzHODgd7zpeINw==
X-Received: by 2002:a17:903:1ce:b0:2dd:ad74:ac1d with SMTP id
 d9443c01a7336-2f03f1ea44bmr381944325ad.24.1796099646230; 
 Mon, 30 Nov 2026 20:34:06 -0800 (PST)
Received: from NB150512.ADVANTECH.CORP (180-177-145-62.dynamic.kbronet.com.tw.
 [180.177.145.62]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f191464sm180000515ad.1.2026.11.30.20.34.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 20:34:05 -0800 (PST)
From: Hsieh Hung-En <hungen3108@gmail.com>
To: neil.armstrong@linaro.org, jesszhan0024@gmail.com, dianders@chromium.org
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, hoegeun.kwon@samsung.com,
 human.hwang@samsung.com, dh09.lee@samsung.com, treding@nvidia.com,
 andrzej.hajda@intel.com, dri-devel@lists.freedesktop.org,
 linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org,
 Hsieh Hung-En <hungen3108@gmail.com>
Subject: [PATCH 0/2] drm/panel: samsung-s6e3ha2: Convert to mipi_dsi_*_multi()
Date: Tue,  1 Dec 2026 12:33:55 +0800
Message-ID: <20261201043357.2064027-1-hungen3108@gmail.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series converts the Samsung S6E3HA2 MIPI-DSI panel driver to the
mipi_dsi_*_multi() helpers and fixes an error-handling bug in
s6e3ha2_disable() beforehand:

- Patch 1 fixes s6e3ha2_disable() so that DCS command failures are logged
  and ignored rather than returning early and leaving panel->enabled set.
- Patch 2 converts the driver to mipi_dsi_*_multi(), removing the custom
  hidden-return macros and deprecated MIPI DSI helpers. Patch 2 is
  intended to be a functional no-op apart from error logging; see the
  patch notes for how the command sequences were verified.

Note: While converting s6e3ha2_enable(), I noticed that it calls
s6e3ha2_test_key_on_f0(), then calls the brightness update sequence
which ends with s6e3ha2_test_key_off_f0(). As a result, the subsequent
commands (s6e3ha2_aor_control() through s6e3ha2_test()) are sent after
the F0 test key has been locked, followed by a second
s6e3ha2_test_key_off_f0() call. I intentionally left this command
sequence unchanged to avoid altering existing hardware behavior without
access to the panel. Please let me know if this should be handled
differently.

Compile-tested on arm64 with W=1, building each patch individually; not
tested on hardware.

Hsieh Hung-En (2):
  drm/panel: samsung-s6e3ha2: Ignore DCS errors in disable()
  drm/panel: samsung-s6e3ha2: Use mipi_dsi_*_multi() functions

 drivers/gpu/drm/panel/panel-samsung-s6e3ha2.c | 286 ++++++++----------
 1 file changed, 124 insertions(+), 162 deletions(-)


base-commit: 5de4885dae61a0e1708402e1fbf8f9d600ef1f4f
-- 
2.43.0

