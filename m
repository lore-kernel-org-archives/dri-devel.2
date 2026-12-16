Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFFDD606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:14:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=HFcwSO6T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 61771112B0F;
	Wed, 16 Dec 2026 17:14:23 +0000 (UTC)
Received: from mail-pl1-f227.google.com (mail-pl1-f227.google.com
 [209.85.214.227])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 35DA8112B0F
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 17:14:17 +0000 (UTC)
Received: by mail-pl1-f227.google.com with SMTP id
 d9443c01a7336-2f47a86637fso13078225ad.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:14:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797441257; x=1798046057;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=QMKdOqGAv8tWAmL+TMsG4ifDl2HF6mAP+8XKkKgB0/8=;
 b=drmjeDTuOP6+uzDD8VUHzGuUcszPkeBv786+wFVPxPASsb5wNbmkrb/Uk7f9S/HNWF
 1MJr2TLakvLtgrDodOH1MaBMkKOuCjyQZu1GJo9z+eSLKMAIRt6izaxaIgY1mbrwnd6q
 VDxEznoFDVLR1xNldI0t3d8otOCRIovEZNEY/XYs8RNOD3LDIRHxc0jz/hy6WfAFV7Lv
 RgJTe1XcawfgVax4v6xpadFVfAUuxX65zvwyFEZyqCABV+pBY71sRemg0z3THb56HHIB
 ac98+L+UzPK1G6bKOyPQ+n0l/cHw88tNz5l9aBDJFBsM/P/s4Ph8jbh8wuaDLAZUds69
 vJFA==
X-Gm-Message-State: AB4q+uG7RMDFjxNzplGgVTHhf1yrWx7PORIWXdVT/C/mih4ByYFjXx2C
 unWw+TBo0QkmgyHII/K17ll0h/Rg78K13ZPNDlO8L4Zhss1JY1MW2aHPuTsyuSO8D1RNWKgBtqN
 83a5kPIK+yCQstOp2BKz63VLjB5ig1Oo450RzcdwuJ+Ra/j7iJ48gzhjasdWTORb3toeEeEojv0
 i0N+RJCqnfjytgr9eJBouErctugxQtzSuOx4/IKZRsDWJT3gHjqwKNCqsZ/0FAwt0R0KFbwUjnb
 cdE2Rx2i/4X1RwAzMFU
X-Gm-Gg: AZFdTZcYxZqrnXzlnDaM2xWxfqoI5pAKBlgjEXW6fMUIEYW9t88uJiggftK3HtyE/mX
 IRUjxYJbZFEjjQOPofHBQS/WbGPElQ/2TX9/ZwYEKaB4oKx4LZW2Swd8UT/EDM9qxyht/u8xeO2
 KoyFGsFzLW5KF197PcXH9KrYq30su4kR95BgwDlSK1fRiTX1UjaF7UkIjCGeRt+CoPpyNOKoS0j
 FM+uQBTtN1kMlLOlcIQSYq9yO/JMygAatgPxpTyeDdSJVHdD7Qb1SYL51pd2VhvIXjfNM4NMteT
 2laTDgiJCNYOSyM1QV1zqp0fcmbcpcnZnaA6sc9AyDz+RIrjo6gF9PlxRFTacjGWo254+6S3qha
 JHnqpNREP2NrT/mN0EH/+4D6cbOZawNnJYMtoQ7Q7SeF166xGm/4y+ARyW7YkYQ75pwYv+lPglv
 igumcuTqvac9ZSmn8I/pCid76L+FfO3U58y/UseHQpbq8=
X-Received: by 2002:a17:903:1985:b0:2e9:7ff5:5459 with SMTP id
 d9443c01a7336-2f51f41612cmr33433955ad.15.1797441256472; 
 Wed, 16 Dec 2026 09:14:16 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
 by smtp-relay.gmail.com with ESMTPS id
 d9443c01a7336-2f51ba87a3esm1335305ad.42.2026.12.16.09.14.15
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 16 Dec 2026 09:14:16 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-4a589b28bddso1415896f8f.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:14:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=broadcom.com; s=google; t=1797441254; x=1798046054;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=QMKdOqGAv8tWAmL+TMsG4ifDl2HF6mAP+8XKkKgB0/8=;
 b=HFcwSO6ToGjCoTpcQJMkk9bGlupHPO5Z0msQ2zbTWlQui73H0cNEepPt10JDU1J0qY
 pm++zr0VfCf7FpeAS5rVKRtPPYdUrKdp2eD7RiQ6RNpL6VoT4b+7laqz4Qnqj9QiHk0H
 IhMvDu/MLrn9HP0O+1eKpnD81YyW07L6FWf7Q=
X-Received: by 2002:a05:6000:3104:b0:4a4:6f81:ca15 with SMTP id
 ffacd0b85a97d-4ea7ebdcb27mr5073458f8f.15.1797441254415; 
 Wed, 16 Dec 2026 09:14:14 -0800 (PST)
X-Received: by 2002:a05:6000:3104:b0:4a4:6f81:ca15 with SMTP id
 ffacd0b85a97d-4ea7ebdcb27mr5073400f8f.15.1797441253863; Wed, 16 Dec 2026
 09:14:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214223758.3104349-1-zack.rusin@broadcom.com>
In-Reply-To: <20261214223758.3104349-1-zack.rusin@broadcom.com>
From: Ian Forbes <ian.forbes@broadcom.com>
Date: Wed, 16 Dec 2026 11:14:02 -0600
X-Gm-Features: Aa3M54o9rSXat6jJIcrcBQ_YZBd5EAhJB5dbI7ZyhM7paPHpngnnSpAQ3ic1h0w
Message-ID: <CAO6MGtihJ+2o7u29r3-GPhoTnTJqLRgGg_Z35Y6Q9FK_iBAVPg@mail.gmail.com>
Subject: Re: [PATCH] drm/vmwgfx: Fix use-after-free of the DX query context
To: Zack Rusin <zack.rusin@broadcom.com>
Cc: dri-devel@lists.freedesktop.org, maaz.mombasawala@broadcom.com, 
 Zero Day Initiative <zdi-disclosures@trendmicro.com>, stable@kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature";
 micalg=sha-256; boundary="00000000000081214f0662c367d9"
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000081214f0662c367d9
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 4:38=E2=80=AFPM Zack Rusin <zack.rusin@broadcom.com=
> wrote:
>
> When a DX query MOB is moved to system memory, the driver uses its
> context to read back the queries. Since context destruction doesn't
> take the binding_mutex, the context can be freed while the driver
> is still using it.
>
> Take the binding_mutex when setting and clearing the query MOB's
> context pointer, just as we already do when reading it. Make sure
> we don't clear the pointer if another context has since bound the
> same MOB.
>
> Fixes: fd11a3c0bd39 ("drm/vmwgfx: Add DX query support. Various fixes.")
> Reported-by: Zero Day Initiative <zdi-disclosures@trendmicro.com> # ZDI-C=
AN-33336
> Cc: stable@kernel.org
> Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
> ---
>  drivers/gpu/drm/vmwgfx/vmwgfx_context.c | 45 +++++++++++++++----------
>  drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c |  3 +-
>  2 files changed, 29 insertions(+), 19 deletions(-)
>

Reviewed-by: Ian Forbes <ian.forbes@broadcom.com>

--00000000000081214f0662c367d9
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
z9qD+M/gv501voVOIxK6HaEYo9dCABF+gUEPKF1Gja+YG5bi2jJPrAnf/rFQvxUATGThRhPP89SQ
3K9hxA/hT3rl+RKCYMBG6+AiQOnoTPax1XfuQ7hi0eor9SK9N8NsrAVnxMFAmPKwrlin5iCk5PUF
5o5rWrBUQ3Avrp3sukBN0MZC7jtZCVc/fXCKKA9H5cLMt8GdzA9I5dCWGN+gHQgc0SQbwiBmghfg
ZHC5AU+WJyXT+//xHh3WQg8bW089P0ECAwEAAaOCAdswggHXMA4GA1UdDwEB/wQEAwIFoDAMBgNV
HRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDovL3NlY3VyZS5n
bG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5BggrBgEFBQcwAYYt
aHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUGA1UdIAReMFww
CQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUFBwIBFiZodHRw
czovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDagNKAyhjBodHRw
Oi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwIgYDVR0RBBswGYEX
aWFuLmZvcmJlc0Bicm9hZGNvbS5jb20wEwYDVR0lBAwwCgYIKwYBBQUHAwQwHwYDVR0jBBgwFoAU
ACk2nlx6ug+vLVAt26AjhRiwoJIwHQYDVR0OBBYEFH5y7QAO/OZBgPYFjPopkSxR2gZRMA0GCSqG
SIb3DQEBCwUAA4ICAQBTw/KmOQ/2VmNvavL6nwXI9Gv2IfJz9qpkYC1UU7e+RGl17b5LQSTBJtk6
QzOTFeywdk321lYnbqFSpPVlJC0bSeP+7kEgzQ51u607VSHVDZxOQDg9FlspgnMZ4zofmkhvYtra
wj0aWXky6Pici6HotIScFryAW3juTqiTeF/WQLb83lrXHJgVwuQpPsGydeWAMg7HF77IGhPGeXCe
vN5+FkaNa5p9swxfIpgkmNA6xuqeNreQEhPe6XerDVEVsib7HYfF4WAHJbhwRe80cpVCcUZF3ucx
TaAFPWhoDq7O82yGkxzKmDPYYO3gjRhQ/2Zxvdgkw+p4eM9pfsS7P3GEwj9t2iIM4YDc/vWhp/bQ
ObsmleizfNYET812PkzpQVgt9HAUrG8lGAkTEzPS4Wm0rXMrg4RtEDuACNRyoJZS2VboUQ4KYbR5
2Oxepjnpu6r3dqO+PJstVzNabpJGvEG+xl9TxP2CVvtejo9dG5nHeNZrIfFJ67+sUSRUMOg3zEas
D7FWsI36eJ8LkZkXqkIjdEEw0+1/e9NUup8hh9j/XpSY9sOEL6fm18OsOADZDreGAYIBGNbwUuC6
BVwlmuGr+YFVHTHgRcFitfPlbZBaFAEZpJACgLMby7iTo7/sTguR6w9/pZ0IZfRHvom39Uo0HoPh
W87VZcIXkwF/UXk+DjGCAlcwggJTAgEBMGIwUjELMAkGA1UEBhMCQkUxGTAXBgNVBAoTEEdsb2Jh
bFNpZ24gbnYtc2ExKDAmBgNVBAMTH0dsb2JhbFNpZ24gR0NDIFI2IFNNSU1FIENBIDIwMjMCDH6b
z/2LSc7vm8OCcjANBglghkgBZQMEAgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQgWdPsPRpPj+fCFPk5
Y1ndOB/emGxjhtRB3f63ZqyLVOAwGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0B
CQUxDxcNMjYxMjE2MTcxNDE0WjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFlAwQBKjALBglghkgB
ZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzALBglghkgBZQMEAgEw
DQYJKoZIhvcNAQEBBQAEggEAKYjVWhxINjhLZC4YnA0gUSoFCYIn6cSt/Fkl6tPsyCA/0CoD4K5e
NQxywgUp9YRdvLSS3am8eE4BJLHEZycQJUHcZrE75F6nCxhKJjEz265arVXSMjR12e9HQPgLY2VK
vvOvuoevxL4YoKjkqnMkWxEz2bVz4e8Ds+4oHzLJN/vARtcLhBLSB+MTecFFRw4w9lJEsEzB7Yqk
lbYYn4ozw1BD2TY90gYsPDaxipzdj93MjSZNmaTE4UQCVxUthjY1/TTaimo09vAxR6+OhNjKmnUA
1+kyfWSpnrnrK28LNXRdwqf37jlZ5OgSsm9UnGw/7Lo/Rm5S4Pqposlppn0qzQ==
--00000000000081214f0662c367d9--
