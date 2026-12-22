Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7D05606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 02:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QF9nTf1w
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 45D5810E439;
	Tue, 22 Dec 2026 02:26:24 +0000 (UTC)
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com
 [74.125.82.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8622A10EAAB
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 02:26:08 +0000 (UTC)
Received: by mail-dy1-f169.google.com with SMTP id
 5a478bee46e88-38ac3ce644dso53444eec.3
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 18:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797906368; x=1798511168; darn=lists.freedesktop.org;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=uBApS3YVRgJ5a/L2x7xXhKZyOyBoPVsopmDbHw55uPU=;
 b=QF9nTf1wwRk05CvQ9l1s4eeQaujscb55cVGficNqk8llFt+ddqyHMl8Uxt5D2MqO4I
 bXZUcxOBCNgOUzQ0vDNaMsaBY629SW72yAW7x4thhbnev4AtPYD818OqHc4fqXMomf5s
 su8QWah/OP7fZA5h1jCjl+e6TQpr/lhuABW96ju1T4rexH06ZynWGb1Dnw0HIfU42zJg
 /5Ff+3TKs102qqc6c37wOeSDd042CNnsA/wmQo0Q/FPZr9pnaxc0HyILNVKtgWlhrvyY
 ReolK9kdLoCNqxs1QrBl1rHWEil+VP8PMa/qxxns1kWVujhOVf0D9L+lbjqRqKf4M4Fy
 MUYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797906368; x=1798511168;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uBApS3YVRgJ5a/L2x7xXhKZyOyBoPVsopmDbHw55uPU=;
 b=vOWyQk0gIHylEHg930sMPuqYNrZY9O5fCU841NAhnUPtb6uNp4LwUlPXWWMx9/N8Tt
 MIsT00b240BPtf1X2fOyIlPehGA7YNx3dOCqvmH8AlqG8Eu6nLN+WcKM7dU0R/up7C/E
 F/sE+AL8QyZIk2GQjK5j8zHmbYGg855bCQxY4j+VJk/j93W+DqZY/A6yz6TD8v5ChmOW
 ePia7QNVDzDXrcFBcctIVRTUeQRju5gJgPmzDMaDmx3H0NIkCnoiyid+E9P5a4K4TN11
 feDY52td5im6JOEo9QjBzO72LsGCq0Hb2sOzLLvm177Bw5EZF/U45JJr/wnb88E/ocnD
 CcgA==
X-Forwarded-Encrypted: i=1;
 AL+hErF7DGe0oLGC2UxvbzTwlSZHPXlHwSR3vxSy+OXgcNMmarkC9u5lqLtZMh3YbmIigf7GTTDUJg5rxQY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFsou5zeZb0BWu44N8Kb7coLx/EpJfortaYRay4Rv/wQyBTt5rJ
 HhOGVDRLoQOAjJvl6pW1zGp7bA+Ew2zwWrikAo+O//X56Bbo9Z98zBz3
X-Gm-Gg: AZFdTZddl8M7Ep0gtreyTklvIi47fieLNKQJaX0iBWxUbGlK25Rx1r+5dcPPsZwiDu6
 riKEjr02aB/Ch01PqLryg/iU8zjQDkxzaXC0GUhr9uIrqpF6WOl8+gEMCVp8gdpLOEA6AfulqOM
 msMqL5+QJPX77xicm2mHlb5/3EpDiblpbgHuMSSDXf5w27nBq8yFcsGcrjehY9Vy2UUtQMreSqg
 +2QtOoPAf2lPtdJRruWV64iHlGiR6c4OWjfvIwYS0pm789esh1dDSOq1itetVrTAfY4yQwcVG/p
 OWtzp/Ke8pOoesF9Lpas9FM46Iyg2FO+9b9CLC5SfcZijdUmasiT2JymI6xcz2S1AC38+Hl6bt8
 UOkIBpNKlRQObZl9Rm2OIn/adEtGjteFUkjSnLTTLNCqnqitOw/DF/obsmz4NntZmJN7wkXHrFm
 H6A/Y552btkT+IrGBUxCON5jmcjnCoJhjz9WV8ANaV7uV1F7OVc6frRFt0hGVYN7N4NT57TP0OH
 acCe5T/A14zrZykH3sbI4HgPkpETXe8W+JRiJRTDccyKrS5fhRxt/KQ4dwf/oxuei2QJzXQHDhX
 ZOapREA+IAFyVNaebO2UGeSc3XCc3Sw=
X-Received: by 2002:a05:7301:6495:b0:35f:ea17:d171 with SMTP id
 5a478bee46e88-38b18236349mr705809eec.2.1797906367652; 
 Mon, 21 Dec 2026 18:26:07 -0800 (PST)
Received: from localhost.localdomain ([2602:f656:3::4d1])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a337c55sm28916438eec.10.2026.12.21.18.26.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 18:26:07 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Konstantin Sinyuk <ksinyuk@kernel.org>, Koby Elbaz <elbaz.koby@gmail.com>
Cc: Oded Gabbay <ogabbay@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/habanalabs: reject oversized VMA in
 hl_hw_block_mmap()
Date: Tue, 22 Dec 2026 10:26:06 +0800
Message-ID: <179790636614.778303.15463189621623802180@gmail.com>
In-Reply-To: <20261211152921.3704854-1-wirsbf@gmail.com>
References: <20261211152921.3704854-1-wirsbf@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

Hi Konstantin, Koby, Oded,

Gentle ping on this patch. Happy to send a v2 if any adjustments
are needed (including tightening the HL_MMAP_OFFSET_VALUE_MASK
wording in the commit message).

Thanks,
Li Sheng
