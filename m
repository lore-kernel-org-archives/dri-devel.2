Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B262D606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:14:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B1oSx5Kc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B7C210EDDA;
	Wed, 16 Dec 2026 07:14:46 +0000 (UTC)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com
 [209.85.221.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 002D310EDDA
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:14:39 +0000 (UTC)
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-49412eb1474so932609f8f.3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 23:14:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797405278; x=1798010078; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=y1wBOCDORBWdotFX8NgoGQ+BcfDdXN+Oz/yS6GJcHbg=;
 b=B1oSx5KcdOZAhT7KzEziVbTamoLI9/aANnXLBcojqTt54FMmdRt9ndapoJ5VnKQciY
 VnBeiPdO8kohUg/y+uaCf7OgM7/rhFMZ6xoh4qCG25QmdxFz1KusEA4PxDw0svYs0AyW
 Hobi+TzSnQa726ysmOda3t4u40fiZoE/qkJcgtXkcK21bd2zI1t72zIlF3kazb5Dx4zc
 dWyiWgWEHqurLQ39813J/TGiAjwzm1YizJdCJjqRmlf3K+79nubpx7emAD9EOk3zTHjD
 N5/m28B5/9UaO/rU0Uz5Q/fC5UlbtGTMuJ6Su3bl4kNsjFLnevoAPBuD22gUTFttpsRW
 arCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797405278; x=1798010078;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=y1wBOCDORBWdotFX8NgoGQ+BcfDdXN+Oz/yS6GJcHbg=;
 b=syehCl0mHUhsWHbk2S+QmREsyLvHlsXEt7xvr93elsWOFU4+vDn3UjOBUGFYX+RqzA
 ThGiTiMB+kU8HfXCmspPNRI/3A80xyXVD7tadBdypGJHMLtzsoOXQZkyrwMeAQ/9u2EV
 5x/XcM0+PS/vco2QVLH/AKfyxa20tW5AGBK9I6OwdV+1zpxzeIeva5QkV8c8Ddlg4Gno
 ojvMGywbmd/2F1FwsjgYW71mHSRIlMAMJPhKUJaMGCqrJrvNGp/4y6m/s3Dhaulv5T4y
 AFD4WAyAGKvFTZKZLI7geTTEjUFrT83ES0ryi+6A4L+/0d3WyPnVIiGM2IIUUvHceTUH
 JKjA==
X-Forwarded-Encrypted: i=1;
 AL+hErEIvo3vhEc1z9jSujcpae84G6mduIRr75CoYYvRcj3DGSQwLj5kZ7Nf4inp76XzTiGilEshFipDy9E=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFHsny6Kz+45ZmUokpg9Xf6s9DW99K5qIBy2i7qMA6HHyOQLJKb
 /X2FLbF9flLYlgxTHpFZmRsyFh886nXINikM/mGPeemNqo1H1wtZ33HF
X-Gm-Gg: AZFdTZd7Qm4E0UtAUx4sdA32J9zDRfibB9g0U5W0Jd45tE99Jjbjdw3IUxUHcIU5nwM
 L6/KVp8tzFj6paCDwUeuP0dRXVefZ82wFFNph29TUG55TDQzT+lmOG97KwK0Pkz4Welrj77Tg0G
 1riQM8RKxN4OJblD/MWpfAgFiUo/cx31/11YtT1oG/+eAuQ+DcZKvqG7ZF5XAWeMDDmAEEIn/0X
 2u0VD80x7wKno7xYPIRbe632NGEfDLjOFGyrbiWckV1y85gaBNK6vXtVHMLYtfwqw2eTJz67OVN
 Hotn7v91zOshJ2XqGzS4eKcsU4MZYJ8gR/CBx1oYHOLetwj+6IPWXDphLVq46IbbaOQbQsziA0P
 w6WmxdOGefq6Wbrlv0ApttNED6htalhL87vV+G7C3mGoBUK7iXHOnlu9YAfmMWtlWTd4s1kLbnD
 aKdt55MqJlINBvUV9sVBQXa7AaYfVMYCEuMGHz2u/O0zwe1+2pV5yESj+Az4QgiE/jM9jzp2CCc
 R0SuUKxN06P5VKBEz82qaXrQ/3wvK48L1/NSaPYVspNM6Woi+aVO2/Oo9bNyYmIvNltI0Pa9nV5
 h2bwrESIzutkyCe3fh+jTfJRddlWkScggC1ioNstkTuX8kyjUA==
X-Received: by 2002:a05:6000:613:b0:4e8:f317:f840 with SMTP id
 ffacd0b85a97d-4ea5c13bd2fmr3243370f8f.24.1797405278046; 
 Tue, 15 Dec 2026 23:14:38 -0800 (PST)
Received: from Oarchx1c ([95.179.249.152]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea58396485sm3686044f8f.8.2026.12.15.23.14.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 23:14:37 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Sidharth Saha <ssaha2000@gmail.com>
Cc: Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/vkms: stop the composer before the vblank state is
 released
Date: Wed, 16 Dec 2026 08:14:31 +0100
Message-ID: <ayI6MEUYoCkyyCRs@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <6c340ea9-e105-43e3-b38f-b4dc71f1fe87@gmail.com>
References: <20261209161551.560226-1-oaroraetimis@gmail.com>
 <51ca0c6e-a060-4073-ae65-df49ef58b3a7@gmail.com> <ayHAwJlPR6_obiKC@Oarora>
 <6c340ea9-e105-43e3-b38f-b4dc71f1fe87@gmail.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 10:09:12PM -0700, Sidharth Saha wrote:
> Thanks for the quick reply! Could you point me to the series you mean?
> 

[PATCH v2] drm/vkms: Keep composition enabled for concurrent users 
https://lore.kernel.org/all/20261129210542.53757-1-tipreaditya@gmail.com/

[PATCH v4 0/2] drm/vkms: give every composer user its own switch  
https://lore.kernel.org/all/20261119-composer-v4-0-5973fc9296ee@gmail.com/

> On 12/15/2026 3:45 PM, Oarora Etimis wrote:
> > We already have a similar series in the review queue --thank for your contribution!
> 
