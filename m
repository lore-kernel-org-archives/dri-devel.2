Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 726EF606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o/2VYnYL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DEC841131A3;
	Fri, 11 Dec 2026 08:00:26 +0000 (UTC)
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com
 [74.125.224.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC0E010E38E
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 00:56:07 +0000 (UTC)
Received: by mail-yx1-f50.google.com with SMTP id
 956f58d0204a3-67db0791748so371868d50.1
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 16:56:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796950567; cv=none;
 d=google.com; s=arc-20260327;
 b=o9NSQFB+8AXhbuMC4l3M084iIsxBRpD5BqWruZyQEMJdESO8JbxyJ/6t/jRsxNyZKi
 49IMbHmFax6vRtAhvXCK45w1qs4CztPVfR6Kxa80I9pkItKrkIm9bRaTf1PW4rk0BXPW
 1Wq8LXDY9Bc8TBdSGp8xJN/dr7clGK5nIyDaqBDCZn2Q/z3VoJz2l8lJjHO/1uS+Ue5m
 j+eOakSAi5L6qH3pt7sx94BapNJHZEVn2KQVpmCRIZidS955IMJ536RL9lqsWYaD1FFQ
 /5mOB7QuUneR73bNoShnMykgKgIdNI08B527yS4EkEhmhpWLTmHGbzA3fnnlQcZMZgzu
 e17Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=6bXx7KbhdJTQXH0US6F5hju+LegBltUTh6sAAaaxTHc=;
 fh=yocVYsphKof3fGbQzO2RFYEbZbViHsPhX8Z5dhn6ARs=;
 b=WxXDxQPXYwvBonpyugYnYV49B8yj0oFw1iS7ofsCvP6WE7iLuV+DmAu8hBjtkFqqSa
 0vl6dcT7+9/Jc5Yno7iI+ut480gxMxyUGQTYDVu98MFEjdQbc60yE9ARjQ6hB7czhSor
 71ka6dzMmfSknJU+IK7KD3wcryJ/o4knQmb3VYY7x1pisoZzdRp/m8CRdddZoxyOm+kq
 iHxJH7wXwqxBIJe+SG5o+n31VCPzE7+B6xmYCosuK7aXv17A0MdYeAMsPE1SPTHeP27O
 J12KBl9EIYSwcNtfQfgTRH5CCEwI49qcfxJ0av3eyZmnAPfoEgXMuflWn2fdYxrJ5rYz
 fo2A==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796950567; x=1797555367; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=6bXx7KbhdJTQXH0US6F5hju+LegBltUTh6sAAaaxTHc=;
 b=o/2VYnYLvgneas1gyladJJHYmdQVntK7RELQ0UoxwIuU1acYbZ3gPuyE7UWg1iHcfy
 q/fCtOlTdlw8OD+BwDdC4oBMMnNQgpJwAYW/vSQVHaN451O2NNvKL1csTwC+hQx7DzP7
 rgDbOvO1QwQdlDnTntBLExQUZgh9umtGyvi+TN81513OX+LrMHECPy1WtDZJu80kVriY
 mq+yqP4KUutlhyrpLuvCsDeghbIJFxmOsNHvS6n0rTCucC+Cu/MX8God2SN05z6GKnKm
 n61w7SPmqTO0Ij9aXPxHKeQq6Bi2irq2z0n3AQluXp5dVO6V5sG4jM0bIorGL0OIELuX
 WqJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796950567; x=1797555367;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=6bXx7KbhdJTQXH0US6F5hju+LegBltUTh6sAAaaxTHc=;
 b=CY3OayIRErQ2FT53y6Idkz3anc71qAujrOkinRfLI2jlij24+k6M7wpvZaHgLjUrND
 UV/WVY9sUJ1G6oVigIvgA1b8EQr1uP4KLvKi82I8XDynloGZP5OpZadBpIFwI1vT1UMQ
 4lGeD61cxDnwWhpalwye2n7I391foaGCfiQh9Z8AAEfGW3KeMle46AyB5/CA7+H6u7wH
 L1IvrX0L9GyqUQL+1EV5C4UXacK7AuwafH5GDsi4hIULt5IQ7l5GwvI+kU0qOfGKx824
 YmccXHRDDqMktEZUJBAwktFgScWI8uODc3AZEPkHgxfLCnuYK2vkWhW1S/WrClpgrcTF
 ntyQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHcF6sNBFWYKsqHEH50k6DkOszk36p8+B0Mbtr2LqdIY10wLv6ynKSr0mP9PLudu5V07b+me4ctwKA=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+59W+No4CG5yFFko2jGwtk0PwnTDhWLZi8yLVT/BWx85cQWE8r
 HZKfhBBSPS+REIXzg/wtau1fbtuAO1MvPapBflJOGRO1imT+V3eqkeVycTKURN/XYgpkJhHHViz
 jrthfY+HHykrKNFfaUP3J21xbIGuUjm4=
X-Gm-Gg: AZFdTZdQmXn7iwJAIacUB2Oa2Pzn7DO7KbEyDkjhQVnHHI64xhrUW07jtHeCaMAeGMZ
 Ts9q+EMjTr/Xz7993td6eggoSrxQSStIDa9pBzlfNXKQRz/4BjLc985RGJXdH6vFVQ+yqTRoFg4
 hyq6w7SdAEoKqFxMR3JK/Vl3X04Ysoyga1aM2nXhojGuWMC4NqZIMTVxSiTl+QkAOk/sia9f6oH
 lvy1ZFs6p+I4e79jvyTh8z87p+u4DsZwoovK4X1EcuZnj3v45sNQJUXJFEx4zVAwDaSa1zpYnI7
 1fJm0/YDDjuiSpcKxnonKCIO1gcH5xrrlqDIJO0VuSX/g1Z6qG19NtJptYzjoHggAs8FJBDnDZZ
 iA0D9n8qik6/fGMA1BAtQX2UAr6wJ65bTT/pnlQ==
X-Received: by 2002:a05:690e:4011:b0:680:3741:9731 with SMTP id
 956f58d0204a3-680500e9a61mr751968d50.48.1796950566578; Thu, 10 Dec 2026
 16:56:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-xe-s2idle-no-evict-v1-1-96c43a44e590@gmail.com>
In-Reply-To: <20261210-xe-s2idle-no-evict-v1-1-96c43a44e590@gmail.com>
From: =?UTF-8?Q?=C5=81ukasz_Sobala?= <lsobala1@gmail.com>
Date: Fri, 11 Dec 2026 01:55:40 +0100
X-Gm-Features: Aa3M54ow6Bo6JY9tElEhO1HFRLJlY0YuMn-eWHICeLO_-uuJKe6JRFdmtv6rXzQ
Message-ID: <CAMmVqTF5u_GO6xFwQm_2BpaM_-uPi-gU6B1-=6HdrM93EUc3uw@mail.gmail.com>
Subject: Re: [PATCH] drm/xe/pm: Skip flat CCS TT eviction for suspend-to-idle
To: lsobala1@gmail.com
Cc: Matthew Brost <matthew.brost@intel.com>, 
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Matthew Auld <matthew.auld@intel.com>, 
 Lucas De Marchi <demarchi@kernel.org>, intel-xe@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Fri, 11 Dec 2026 08:00:19 +0000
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Sashiko review [1] is correct: SR-IOV VFs still need the eviction for
s2idle. I will address this in v2, after other feedback.

[1] https://lore.kernel.org/all/sashiko-outbox-262182@kernel.org/
