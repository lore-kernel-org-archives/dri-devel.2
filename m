Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CDDE606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:24:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P9a6Qv0R
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C43CF113182;
	Fri, 11 Dec 2026 02:24:16 +0000 (UTC)
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com
 [74.125.82.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C149113185
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 02:24:10 +0000 (UTC)
Received: by mail-dy1-f178.google.com with SMTP id
 5a478bee46e88-38431138772so325559eec.1
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 18:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796955849; x=1797560649; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=k0cOuAFvJ0yu2HthHaIxt3TqjCY0A/4CrvtdIT5Vm+U=;
 b=P9a6Qv0RsV4Odx07X43OvCKAiYlhMxnutUz3XK8DV8bUeuFIFZQxl80F4AfyJzo0PE
 WT7zq+5Kj1E+jVdEK44hO+PfL3f13nErmcG29Bu2jFBPO4S58eaosjj9ihpB/90pXz5n
 SgdxUqs3AnpaD2PnmR+eVT03qYeNZ1ShBv47cTM8aYKIOnQ+tMoVt05sXWbIdgG5G19p
 iDOdHEO22f6LQ//yU1Cs73281lBIieW7JoLRtjMqn+GSDGVeJYi9WNbArtOQW/sRUxf9
 LJQiFdP8r35/LptptfoQ84cbL6maCNvy4QatE91YLR0JE4EpcUI3VGhIByDWnTE60ykP
 baLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796955849; x=1797560649;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=k0cOuAFvJ0yu2HthHaIxt3TqjCY0A/4CrvtdIT5Vm+U=;
 b=do2KniGBohbMqWgHyl139LnQveRQv0uNp8mG46EwgbL5GjiGn6Ze//N1oPz5zlwr2I
 R+eogskzA0srudjU9O+nir00k5FqmPEAr78DRU8SWOIhJbcGUdbpZP/RZdMliDz5Kq87
 fcEd5UqwPIy+LRPLr6q8fru08O7l+UEjII/FS7RwT0OA0rHlT3e0jGvr6gl2YMEUeeUa
 e81SxttpB7zL9LHdzASPria/WtQxCrShYcD0yJdJok9V0wYkNH9a5QKeU/29/FNnkL51
 xQOnVzAHc4Rh4P9wS6gHLb1dTu3UONGQ3yJcXygm/CK94BU1A/XwDKVSQRcoW2Cavy7K
 L9Dg==
X-Gm-Message-State: AB4q+uEmwuc2KZTddweLd4qwH/avjOioNAQpyPD16Dm4Xha0EG6Z2fYj
 NfyAsrgQBsx059rQZMfV7WhV09N2FJ+0QG90YIcTuVz7vGVs34sXHra/koKolNgC
X-Gm-Gg: AZFdTZcRMCe8x6hjb6A3eg3viuSv7vQs8rhwziG1KEfYguRXYdB2diWuGYnlNSOdrsU
 TcNZM+6om5twdgp5AGt09j6EJo3H4cb1FWQTiSo4QL3DpsobX7O9FLXF16jyQxr45fex3Q+qJEZ
 xim82kgGt+jaFQBdtzWSn3aJJpxJsAom3R5eUxW6JHGvmKfU0IIP4DmAGJCGO9UalVorzOYIqEV
 mAc3SZGDl/s+sfrc2ivgopi9rtQrPyM6dsK1WvIuw0nDp0qOT6toDk1WmnW4Z92ow8GtCJ/agmM
 kVr7QjLBbHOPr4le/nY281NJasNW5BALaixOxJd9cLdLtPJY7EfaAMF+uJwwSImvSNgMN8+VHUh
 ytJbCA3xygRTb88ji28IUcfhNn5gHx2KSFTZyil9j000NMQ0fYFXruAnH2ieF+tZ95m9aE4h8Em
 9oetnDh1SJRR1Fe1qQ9fLZp5y9oP9o0IVL/F9oP55RpshS/Tmf3Jtyh4hKCfXJHFKh6twMVbOAN
 qR0uVPfk4ib52tFy01LpDXJPXRWd7NP6IoSaDY0e2r7iZ/n/tr/STzD1WSU4oCkXJC6rOUJRFVP
 ULvZ3lDPJA2IlLVnorZj9aViLRCAqlHGNEdNLxIaW/ENSZfgY1dGtUlGPEjLgbdmJKzUrq/T+d8
 MMHEpI5BpBqH/F/A+4YLmNMOAuE89FOPnX6Kl9xpQ2738ojrHYw==
X-Received: by 2002:a05:7300:7c01:b0:385:5b47:8aad with SMTP id
 5a478bee46e88-389e361d641mr1035954eec.19.1796955849386; 
 Thu, 10 Dec 2026 18:24:09 -0800 (PST)
Received: from localhost ([2405:201:c01e:618d:9f9e:c307:1b71:25b])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389e77bd117sm763861eec.26.2026.12.10.18.24.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 18:24:08 -0800 (PST)
From: Karthik Sarvan <karthiks1mail@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: louis.chauvet@bootlin.com, oaroraetimis@gmail.com, tzimmermann@suse.de,
 melissa.srw@gmail.com, simona@ffwll.ch,
 Karthik Sarvan <karthiks1mail@gmail.com>
Subject: Re: [PATCH] drm/vkms: Add DRM_FORMAT_XBGR8888 support to writeback
Date: Fri, 11 Dec 2026 07:53:52 +0530
Message-ID: <20261211022352.41373-1-karthiks1mail@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261124054953.39432-1-karthiks1mail@gmail.com>
References: <20261124054953.39432-1-karthiks1mail@gmail.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Louis,

Just a gentle ping on this patch. Let me know if anything else is needed.

Thanks,
Karthik Sarvan
