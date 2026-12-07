Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 228B7606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:46:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rIvxl9n+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D5C810FC2A;
	Tue,  8 Dec 2026 15:44:17 +0000 (UTC)
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C31010E004
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 03:36:10 +0000 (UTC)
Received: by mail-dl1-f51.google.com with SMTP id
 a92af1059eb24-1aefd1bf74aso1915258c88.1
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 19:36:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796614570; x=1797219370; darn=lists.freedesktop.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=gEXTkv109ORF3PWh0yNlrcmI/ajz436I5Q76KYVZdLE=;
 b=rIvxl9n+0lYzLyCcOlmRVaasFmkv/ZPcRGqghyNDML5U1EOvYLBc3/P/xhO4Lf8pXA
 8kZmIUS9McRLSUErKL1OL5VEYWBT82AVDf4HoqS43MhdgglpflYLa27IXxHXTrjp/ECn
 GXOEtf+vFNDveuvDGTo1Ea9CX43PH6O6FmJnxasrteMKMFcOIwCLo+75nM0oWs1w6Clh
 bfJU8wYjqyUYMktONEsRID3ZcNyt7MetTmKmUIUUaA9p+dyWfNH1vJci8M8K9roCDO5B
 iSdHlNbdn9FjGVwcTNB9a6def+3s2ccGoig7DJTPrJaqmu3lj/p4iQY1hgrjBT0UkXAc
 pvaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796614570; x=1797219370;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gEXTkv109ORF3PWh0yNlrcmI/ajz436I5Q76KYVZdLE=;
 b=Ns6UpW6P+xHabwLGU95UldnIe4dIKdLQ7UsaJ8XNs40G0q5NbtKf7Knj0lhYjvCEVj
 3PJYRxo74U9i3DeN+iYBSzdxmD1+n1WlH7zHazAEjjaMRKjuz9+icETJTZm/ga1WMFeh
 jtMhZr6e1H3ZGrcbjVu8eWYAQunOtzUugCZK4P+o+JXdX89yV+p7Q3hFWQcu84JQg7ww
 Du7sXNUv+MHALf83d6W5yWwaAv9JkMhTZj9xvGgEpZ6Mmyhco0h8Pj2B1xGle2eNhtqN
 ZVoz++Mo5dt4b1VGALbgxOECRy0BSoKTL0jmlb3KjFsRMYd8hNsoH3ZvUXdOpbRvE5mJ
 2z0g==
X-Forwarded-Encrypted: i=1;
 AL+hErGKHu5RJOefa/B63BcgWF/uJC9gNXcCohGAg9XeYI599gxdjHROu82LHIM+ViywWUHYaFGdTsXXghg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z87dgZJvea6axMT5tkEXJWFq/fpRaN9Ngx1JwJK3QXcR0e54Zym
 5bDZDpWWITfoqd+RxgeNks1jDqZMz8/cKA/w917PKZ3sg/rIm42pkNd0
X-Gm-Gg: AZFdTZd0JfrBXqGguafdGZyChL1vREohQrlIU627F36ktthQDD8WVieMa6D9hfajn6l
 uSHTYvowvWRO9ncABlrQGlzMZ+BAVOc/6VwCdK0YjbqjeugGB65lMsd3LUZATzQh/rcGkm1kba0
 ofB9+26AUvevngMxp9UbGSY96DrVVgf17CYBn14N7AOyEM4UTFQmuC89elTBX+8DrZEZMBlUyP1
 FVYyt2ZqOb78MjB11AGlONmFO0Gisj8v+rKD5Eq0kagvHfOJEbHxIDi9yHkw1LO8OBF0jLmmmAR
 EkTHjJndOj6svmBgRXCaZoZBF3TWJKU40Tq3gs2sgIxhkVjZ4K4/FEyI3GddwEQVGg6qzz33AsA
 MvyhGnyTaTMoAxfreGurs8Y3R+G5n+N9R749LgCRcHw6Rb9Rv5BbiD8qCdan2b0zBWx58NG0tUM
 21Y41qGqdhX6DHmBbo8Ruy1IgtFyDYRLG5oeg9oQy7UI+B8KbqSSUvkN973PxRkQA1KukRX7zww
 RDfXskwYxRWjkD5RpLsSFhS+AMCClIGSLPGlZo/PbIZ5Ct6CiZLdAzroAaLlP74CODDoaQOCaPJ
 puXpcecNkkf0m7O+1qjShIcOvU7asYKdXwuP8lVrIEmMdi9LhlIx1g3lz5bpUjxx07Vaw65jzyt
 W3RyykAgkUIZpDwRTb+Luuc7a6H5HiGNQLNEMNoPWqp4sWqPQafpWw9onwt8TfJBMDJ3D
X-Received: by 2002:a05:701b:2718:b0:1b5:4d7b:9ea8 with SMTP id
 a92af1059eb24-1b5d710e5aamr9586306c88.20.1796614569620; 
 Sun, 06 Dec 2026 19:36:09 -0800 (PST)
Received: from carmenere ([2804:1b3:a942:433b:579a:3158:e545:ed2b])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d6480265sm32450504c88.14.2026.12.06.19.36.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 19:36:09 -0800 (PST)
Date: Mon, 7 Dec 2026 00:36:06 -0300
From: Ellian Costa <elliancarlos@gmail.com>
To: himanshu bakshi <himanshu.bakshi478@gmail.com>
Cc: andy@kernel.org, gregkh@linuxfoundation.org, dennylin0707@gmail.com, 
 cenzhang@linux.microsoft.com, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: fbtft: remove macro trailing semicolon
Message-ID: <axYnjIxbrLrhATFR@carmenere>
References: <20261206154859.87489-1-himanshu.bakshi478@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206154859.87489-1-himanshu.bakshi478@gmail.com>
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Himanshu,

On Sun, Dec 06, 2026 at 09:18:59PM +0530, himanshu bakshi wrote:
> Testing:
> - Compile tested only

I checked every FBTFT_REGISTER_DRIVER() and FBTFT_REGISTER_SPI_DRIVER() user in drivers/staging/fbtft and all already end with a semicolon.

I also loaded and unloaded fb_tls8204 and fb_ili9341 in a QEMU VM (no display attached) with no related warnings or errors.

Reviewed-by: Ellian Costa <elliancarlos@gmail.com>

