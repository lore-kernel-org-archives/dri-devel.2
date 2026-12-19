Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5976E606A32D
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 00:06:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=matbfj0n
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B793510F2EB;
	Sat, 19 Dec 2026 00:06:53 +0000 (UTC)
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com
 [209.85.214.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2984410F302
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 00:06:47 +0000 (UTC)
Received: by mail-pl1-f177.google.com with SMTP id
 d9443c01a7336-2f429e7f22eso21155ad.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 16:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797638807; x=1798243607;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7/hjmJ2KMcjSmpgGJov4UNhYOEpLGZivmyLZFUPhoQg=;
 b=matbfj0no48KG0ZVNugVv7vlOwwaZGu1q+rfORzBwZl93KvelhgQC+0woSLdVfn+DO
 2Sp/971qTSOne/B59J8rnbRfoAf2Hr3H0mhFXd9SMk/j+mh/kjR6Oitwf/aEVRZe5V4b
 geHkTIlKlFPpvMXNa47t0lLAazsgLZdzMQoCzIzowji7d94NetvAfi2u9hLmzrLcravm
 TkNfRtBu1SSLLArCOtlDWo6n6M3huHGYheffj23wyhoB8I4Ic6II4XQzdAtwmnVwHVLB
 vqh66Kcb9TGNUjmcEE59OdtyD/XFbzI9rBOGnLHSVzCQgXj0NQFrshpEhsO73sC/hwPh
 qwBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797638807; x=1798243607;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7/hjmJ2KMcjSmpgGJov4UNhYOEpLGZivmyLZFUPhoQg=;
 b=Nxk4yZoKJfD8OIzVQEkgM2Bgm7nmQm7H3njQd/u7JFc8ftgtJdAnY9lVCDlGRebQWk
 aqyGXF3rPlSpc70EEcmHnmsUNh/UXkEhYBpkfTAplkcW+8hwXQ095IF/YZIIS2OZOHHw
 4dJuI/pJ4HpGP26xrvcCPKwIeOxy+IO75SPjtAngZLqY+0cJTwUOMky6zlk4GtKBegCW
 S/oONIkDJuN6QXVSCnte09R6Jx99l1pO/q4HkVYfka77PzrZg/4nTgtz14sSkJX0OGVD
 m+rPWM2qfMYTA/O3Kj2UtBWbDkzerHOU/5SyNF8y82KubGsrLe+/iIxaiGNQPWufdpJB
 D3hA==
X-Forwarded-Encrypted: i=1;
 AL+hErGmzrXh+2GE90S0ijnTUVcB7lONiqCJpI8h83W0XQmq5NAY60HJwO6sQmapVZcz9CwgbsJSfaU5Erk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFvPDzvjmLnzprpf/sTIN2ZcAAaAry3/RJb0icNiSUNBtJBH7Zn
 yf6sNIysyPaFpH3h4A277+mMq7fK/LfES1DpMOBtNR7bnz42lw+VAZFrkL1GTOxbJtC4lFmZavv
 Kc0yvu3SO
X-Gm-Gg: AZFdTZdtmNyjnnySleT2fksj4pLXisaBaSfOqMpODNRCcQyEZH4IlZLX1Nh0aVKqEXA
 fRsBEUPHpHTDhTnc43aNFoqy4Ma6z9YzTBmFRqqiWIBJXHncwA5BisXe6YzDlldOuDSUNNViwPb
 WX3ylUkYx4baMaNN9R7fV6WnT5ZIy/5mXLI1CibvqUTDAUy4TLIlRHvmp0NB88+z6hLpO7H1XFX
 yIUdKyNNqbBORvgesTHJdH6aDhb1NFxBkNKl/XFZVa98gpHYXItfC7XjZJYgjRXj+q5Sk90ykKp
 gBLwopfM9CEoPuKPrhXlD3naOPkLOHPr66Hb5ItvHh7NN5zB5sWlGERFYLG5k89Ro2+n5J1wg+n
 kM9pHfNKF799XyJijcMG5hLLEHOP93Feft7Xa8fL35zQp1Yd5SU8MkfV0XvMQAqfwhshV1K07j+
 Z2PntRt9QXNe5SVTalHowKDilHmXdXVzF9Z6xx2KL9K+K1wW4SM1lZmq3oeUzT/4s+Y4X8wwibc
 9Z5y1TSyS35SFz1dRyLNK5fEmv/0gvysJwcIBHVw2/HFXXP7Ahdzp6mxCt/ZykmLspiaFVcyLNP
 +lQ+YcWTjawSD2I7fTK9g3aiUqGYfBGbVABa7WUYB9mIkHTWuzhZJBgBCplDQIUJIxlCZx+FiKH
 sLnTAvC4DgO2V
X-Received: by 2002:a17:902:ef09:b0:2f1:b88d:c4a7 with SMTP id
 d9443c01a7336-2f5858606a3mr943815ad.33.1797638805966; 
 Fri, 18 Dec 2026 16:06:45 -0800 (PST)
Received: from google.com (176.13.105.34.bc.googleusercontent.com.
 [34.105.13.176]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9b086e607sm337062a91.7.2026.12.18.16.06.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 16:06:45 -0800 (PST)
Date: Fri, 18 Dec 2026 16:06:42 -0800
From: Vipin Sharma <vipinsh@google.com>
To: David Matlack <dmatlack@google.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 linux-scsi@vger.kernel.org, 
 liveupdate@lists.linux.dev, Alexander Graf <graf@amazon.com>, 
 Alex Deucher <alexander.deucher@amd.com>, Alex Williamson <alex@shazbot.org>, 
 Bjorn Helgaas <bhelgaas@google.com>,
 Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>,
 "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
 Jason Gunthorpe <jgg@nvidia.com>, Jonathan Corbet <corbet@lwn.net>, 
 Josh Hilke <jrhilke@google.com>, Kenneth Feng <kenneth.feng@amd.com>, 
 Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Oliver O'Halloran <oohall@gmail.com>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pasha Tatashin <tatashin@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
 Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <skhan@linuxfoundation.org>,
 Simona Vetter <simona@ffwll.ch>, Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: Re: [PATCH v3 03/20] drm/amd/pm: Use pci_saved_config_get_dword() to
 restore config space
Message-ID: <20261219000622.GA2160699.vipinsh@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-4-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215215406.985352-4-dmatlack@google.com>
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 21:53:49 +0000, David Matlack wrote:
> Read the configuration space header saved by the PCI core with
> pci_saved_config_get_dword() in smu_v13_0_6_restore_pci_config(),
> instead of reading pci_dev.saved_config_space[] directly.
>
> The PCI core is changing how it stores a device's saved configuration
> space, and saved_config_space[] is going away.
>
> No functional change intended.
>
> Signed-off-by: David Matlack <dmatlack@google.com>

Reviewed-by: Vipin Sharma <vipinsh@google.com>
